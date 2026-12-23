import hashlib
from io import BytesIO
import re
import unittest
from unittest.mock import patch

import sync


class ReleaseTests(unittest.TestCase):
    def setUp(self):
        self.product = "azforge"
        self.formula = re.sub(sync.VERSION, "0.1.0", sync.Path("Formula/azforge.rb").read_text())
        self.release = {"tag_name": "v1.0.0", "draft": False, "prerelease": False}
        self.sha = "a" * 40
        self.run = {
            "path": ".github/workflows/release.yml", "event": "push", "head_branch": "v1.0.0",
            "head_sha": self.sha, "status": "completed", "conclusion": "success", "html_url": "run",
        }

    def guard(self, ancestry="ahead", **changes):
        with patch.object(sync, "api", side_effect=[
            {"object": {"type": "tag", "sha": "b" * 40}},
            {"object": {"type": "commit", "sha": self.sha}},
            {"status": ancestry},
            {"workflow_runs": [self.run | changes]},
        ]):
            return sync.release_ready(self.product, self.release["tag_name"])

    def test_exact_tag_push_on_main(self):
        self.assertTrue(self.guard())
        self.assertFalse(self.guard(status="in_progress", conclusion=None))
        for change in ({"ancestry": "diverged"}, {"event": "workflow_dispatch"},
                       {"head_branch": "main"}, {"head_sha": "c" * 40},
                       {"path": ".github/workflows/ci.yml"}, {"conclusion": "failure"}):
            with self.subTest(change=change), self.assertRaises(ValueError):
                self.guard(**change)

    def test_never_downgrade_or_accept_preview(self):
        self.release["tag_name"] = "v0.0.0"
        self.assertEqual(sync.update(self.product, self.formula, self.release), self.formula)
        for change in ({"tag_name": "v1.0.0-rc.1"}, {"prerelease": True}, {"draft": True}):
            with self.subTest(change=change), self.assertRaises(ValueError):
                sync.update(self.product, self.formula, self.release | change)

    def test_verify_each_archive_and_keep_local_tests(self):
        files = {f"azforge-1.0.0-{target}.tar.gz": target.encode() for target in sync.TARGETS}
        files["SHA256SUMS"] = "".join(
            f"{hashlib.sha256(data).hexdigest()}  {name}\n" for name, data in files.items()
        ).encode()
        self.release["assets"] = [
            {"name": name, "digest": "sha256:" + hashlib.sha256(data).hexdigest()}
            for name, data in files.items()
        ]
        with patch.object(sync, "release_ready", return_value=True), patch.object(
            sync, "urlopen", side_effect=lambda url, timeout: BytesIO(files[url.split("/")[-1]])
        ):
            updated = sync.update(self.product, self.formula, self.release)
            self.assertEqual(updated.count("/v1.0.0/azforge-1.0.0-"), 4)
            self.assertEqual(updated.split("def install")[1], self.formula.split("def install")[1])
            for name in list(files):
                with self.subTest(name=name), patch.dict(files, {name: b"corrupt"}), self.assertRaises(ValueError):
                    sync.update(self.product, self.formula, self.release)

    def test_verified_product_survives_another_products_failure(self):
        writes = {}
        with patch.object(sync, "PRODUCTS", ("azbus", "azforge")), patch.object(
            sync, "api", side_effect=[ValueError("invalid asset"), self.release]
        ), patch.object(sync, "update", return_value="verified"), patch.object(
            sync.Path, "write_text", lambda path, text: writes.update({path.name: text})
        ), patch.dict(sync.os.environ, {}, clear=True):
            with self.assertRaisesRegex(SystemExit, "azbus"):
                sync.main()
        self.assertEqual(writes, {"azforge.rb": "verified"})

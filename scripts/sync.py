"""Refresh only the URL and checksum fields of the tap's own formulae."""

import hashlib
from http.client import HTTPException
import json
import os
from pathlib import Path
import re
import subprocess
from urllib.request import urlopen


PRODUCTS = ("azuniverse", "azforge", "azuifer", "azguard", "azbus", "azcrate", "azcipher")
TARGETS = {
    f"{arch}-{system}"
    for arch in ("aarch64", "x86_64")
    for system in ("apple-darwin", "unknown-linux-gnu")
}
VERSION = r"(?:0|[1-9]\d*)(?:\.(?:0|[1-9]\d*)){2}"


def api(product, path):
    return json.loads(subprocess.check_output(["gh", "api", f"repos/monk-eee/{product}/{path}"]))


def on_release_branch(product, sha):
    def contains(head):
        return head == sha or api(product, f"compare/{sha}...{head}?per_page=1")["status"] == "ahead"

    if contains(api(product, "git/ref/heads/main")["object"]["sha"]):
        return True
    return any(
        contains(branch["object"]["sha"])
        for branch in api(product, "git/matching-refs/heads/release/")
        if branch["ref"].startswith("refs/heads/release/")
    )


def release_ready(product, tag):
    ref = api(product, f"git/ref/tags/{tag}")["object"]
    if ref["type"] == "tag":
        ref = api(product, f"git/tags/{ref['sha']}")["object"]
    sha = ref["sha"]
    if ref["type"] != "commit" or not on_release_branch(product, sha):
        raise ValueError(f"{product} {tag}: tag is not a commit on main or a release/* branch")
    runs = api(product, "actions/workflows/release.yml/runs"
               f"?event=push&branch={tag}&head_sha={sha}")["workflow_runs"]
    if not runs or any(runs[0][k] != v for k, v in {
        "path": ".github/workflows/release.yml", "event": "push", "head_branch": tag,
        "head_sha": sha,
    }.items()):
        raise ValueError(f"{product} {tag}: no successful tag release at {sha}")
    print(runs[0]["html_url"], flush=True)
    if runs[0]["status"] in ("queued", "in_progress", "waiting", "pending", "requested"):
        print(f"{product} {tag}: release still running; will retry next sync")
        return False
    if runs[0]["status"] != "completed" or runs[0]["conclusion"] != "success":
        raise ValueError(f"{product} {tag}: release did not succeed at {sha}")
    return True


def digest(url):
    with urlopen(url, timeout=60) as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def update(product, text, release):
    tag = release["tag_name"]
    if release["draft"] or release["prerelease"] or not re.fullmatch("v" + VERSION, tag, re.ASCII):
        raise ValueError(f"{product}: expected a stable vX.Y.Z release")
    root = f"https://github.com/monk-eee/{product}/releases/download/"
    pair = re.compile(
        rf'url "{re.escape(root)}v({VERSION})/{product}-\1-([\w-]+)\.tar\.gz"'
        r'(\s+)sha256 "[0-9a-f]{64}"'
    )
    matches = pair.findall(text)
    if (len(matches) != 4 or {target for _, target, _ in matches} != TARGETS
            or len({version for version, _, _ in matches}) != 1):
        raise ValueError(f"{product}: unexpected formula layout")
    old, new = matches[0][0], tag[1:]
    if tuple(map(int, new.split("."))) <= tuple(map(int, old.split("."))):
        return text

    if not release_ready(product, tag):
        return text
    base = root + tag + "/"
    assets = {item["name"]: item["digest"] for item in release["assets"]}
    with urlopen(base + "SHA256SUMS", timeout=60) as stream:
        manifest = stream.read(1024 * 1024 + 1)
    if (len(manifest) > 1024 * 1024 or
            "sha256:" + hashlib.sha256(manifest).hexdigest() != assets["SHA256SUMS"]):
        raise ValueError(f"{product}: invalid SHA256SUMS")
    sums = {}
    for line in manifest.decode().splitlines():
        sha, name = line.split()
        if name in sums or not re.fullmatch("[0-9a-f]{64}", sha):
            raise ValueError(f"{product}: ambiguous or malformed SHA256SUMS")
        sums[name] = sha

    def replace(match):
        _, target, space = match.groups()
        name = f"{product}-{new}-{target}.tar.gz"
        sha = sums[name]
        if assets[name] != "sha256:" + sha or digest(base + name) != sha:
            raise ValueError(f"{name}: archive checksum mismatch")
        return f'url "{base}{name}"{space}sha256 "{sha}"'

    print(f"{product}: {old} -> {new}", flush=True)
    return pair.sub(replace, text)


def main():
    changes = {}
    failed = []
    for product in PRODUCTS:
        path = Path("Formula", product + ".rb")
        original = path.read_text()
        try:
            result = update(product, original, api(product, "releases/latest"))
        except (ValueError, KeyError, OSError, HTTPException, subprocess.CalledProcessError) as error:
            print(f"{product}: verification failed: {error}", flush=True)
            failed.append(product)
            continue
        if result != original:
            changes[path] = result
    for path, text in changes.items():
        path.write_text(text)
    if changes and "GITHUB_OUTPUT" in os.environ:
        with open(os.environ["GITHUB_OUTPUT"], "a") as output:
            print("verified=true", file=output)
    if failed:
        raise SystemExit("Failed verification: " + ", ".join(failed))


if __name__ == "__main__":
    main()

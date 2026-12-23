"""Refresh only the URL and checksum fields of the tap's own formulae."""

import hashlib
import json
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


def require_release(product, tag):
    ref = api(product, f"git/ref/tags/{tag}")["object"]
    if ref["type"] == "tag":
        ref = api(product, f"git/tags/{ref['sha']}")["object"]
    sha = ref["sha"]
    if ref["type"] != "commit" or api(product, f"compare/{sha}...main?per_page=1")["status"] not in (
        "ahead", "identical"
    ):
        raise ValueError(f"{product} {tag}: tag is not a commit on main")
    runs = api(product, "actions/workflows/release.yml/runs"
               f"?event=push&branch={tag}&head_sha={sha}")["workflow_runs"]
    if not runs or any(runs[0][k] != v for k, v in {
        "path": ".github/workflows/release.yml", "event": "push", "head_branch": tag,
        "head_sha": sha, "status": "completed", "conclusion": "success",
    }.items()):
        raise ValueError(f"{product} {tag}: no successful tag release at {sha}")
    print(runs[0]["html_url"], flush=True)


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

    require_release(product, tag)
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
    for product in PRODUCTS:
        path = Path("Formula", product + ".rb")
        original = path.read_text()
        result = update(product, original, api(product, "releases/latest"))
        if result != original:
            changes[path] = result
    for path, text in changes.items():
        path.write_text(text)


if __name__ == "__main__":
    main()

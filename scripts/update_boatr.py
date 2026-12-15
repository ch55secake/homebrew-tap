"""Create or update the boatr formula from GitHub release metadata."""

import json
from pathlib import Path
import re
from string import Template
import sys


def render(release, current):
    tag = release["tag_name"]
    if not re.fullmatch(r"v\d+\.\d+\.\d+", tag):
        raise ValueError(f"Unexpected boatr tag: {tag}")
    version = tag[1:]
    if current:
        previous = re.search(r"/download/v([\d.]+)/boatr_", current).group(1)
        if tuple(map(int, version.split("."))) <= tuple(map(int, previous.split("."))):
            return current

    assets = {asset["name"]: asset.get("digest") for asset in release["assets"]}
    checksums = {}
    for platform in ("darwin_arm64", "darwin_amd64", "linux_arm64", "linux_amd64"):
        name = f"boatr_{version}_{platform}.tar.gz"
        digest = assets.get(name)
        if not re.fullmatch(r"sha256:[0-9a-f]{64}", digest or ""):
            raise ValueError(f"Missing or invalid SHA-256 for {name}")
        checksums[platform] = digest[7:]
    template = Template(Path("templates/boatr.rb.tpl").read_text())
    return template.substitute(version=version, **checksums)


if __name__ == "__main__":
    release = json.load(sys.stdin)
    path = Path("Formula/b/boatr.rb")
    current = path.read_text() if path.exists() else ""
    updated = render(release, current)
    if updated != current:
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(updated)
        print(f"tag={release['tag_name']}")

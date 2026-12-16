"""Update Nova from the latest published GitHub release JSON on stdin."""

import hashlib
import json
from pathlib import Path
import re
import sys
from urllib.request import urlopen


def render(formula, release, boat_digest):
    tag = release["tag_name"]
    if not re.fullmatch(r"v\d+\.\d+\.\d+", tag):
        raise ValueError(f"Unexpected Nova tag: {tag}")
    version = tag[1:]
    current = re.search(r"/download/v([\d.]+)/nova_", formula).group(1)
    if tuple(map(int, version.split("."))) <= tuple(map(int, current.split("."))):
        return formula

    assets = {asset["name"]: asset["digest"] for asset in release["assets"]}
    for os_name in ("darwin", "linux"):
        for arch in ("amd64", "arm64"):
            suffix = f"_{os_name}_{arch}.tar.gz"
            name = f"nova_{version}{suffix}"
            digest = assets.get(name)
            if not re.fullmatch(r"sha256:[0-9a-f]{64}", digest or ""):
                raise ValueError(f"Missing or invalid SHA-256 for {name}")
            formula, count = re.subn(
                rf'({re.escape(suffix)}"\n\s+sha256 ")[0-9a-f]{{64}}"',
                rf'\g<1>{digest[7:]}"',
                formula,
            )
            if count != 1:
                raise ValueError(f"Expected one formula entry for {suffix}")
    if not re.fullmatch(r"[0-9a-f]{64}", boat_digest):
        raise ValueError("Missing or invalid Boat checksum")
    formula, count = re.subn(
        rf'/v{re.escape(current)}/contrib/providers/boat.py"\n    sha256 "[0-9a-f]{{64}}"',
        f'/v{version}/contrib/providers/boat.py"\n    sha256 "{boat_digest}"',
        formula,
    )
    if count != 1:
        raise ValueError("Expected one Boat resource matching Nova")
    formula = re.sub(r"^  revision \d+\n", "", formula, flags=re.MULTILINE)
    return formula.replace(f"/v{current}/nova_{current}_", f"/v{version}/nova_{version}_")


if __name__ == "__main__":
    path = Path("Formula/n/nova.rb")
    original = path.read_text()
    release = json.load(sys.stdin)
    tag = release["tag_name"]
    if not re.fullmatch(r"v\d+\.\d+\.\d+", tag):
        raise ValueError(f"Unexpected Nova tag: {tag}")
    url = f"https://raw.githubusercontent.com/ch55secake/nova/{tag}/contrib/providers/boat.py"
    with urlopen(url, timeout=30) as adapter:
        updated = render(original, release, hashlib.sha256(adapter.read()).hexdigest())
    if original != updated:
        path.write_text(updated)

"""Create or upgrade the Helios cask from a stable GitHub release."""

import json
from pathlib import Path
import re
import sys


def render(current, release):
    tag = release["tag_name"]
    if not re.fullmatch(r"v[0-9]+\.[0-9]+\.[0-9]+", tag):
        raise ValueError("Unexpected Helios version")
    version = tag[1:]
    if current:
        old = re.search(r'version "([\d.]+)"', current).group(1)
        if tuple(map(int, old.split("."))) >= tuple(map(int, version.split("."))):
            return current
    name = f"Helios-{tag}-aarch64.dmg"
    assets = {asset["name"]: asset.get("digest") for asset in release["assets"]}
    digest = assets.get(name)
    if not re.fullmatch(r"sha256:[0-9a-f]{64}", digest or ""):
        raise ValueError(f"Missing or invalid digest for {name}")
    return f'''cask "helios" do
  version "{version}"
  sha256 "{digest[7:]}"

  url "https://github.com/ch55secake/helios/releases/download/v#{{version}}/Helios-v#{{version}}-aarch64.dmg"
  name "Helios"
  desc "Monitor developer workloads by project and worktree"
  homepage "https://github.com/ch55secake/helios"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Helios.app"
end
'''


if __name__ == "__main__":
    path = Path("Casks/helios.rb")
    current = path.read_text() if path.exists() else ""
    release = json.load(sys.stdin)
    updated = render(current, release)
    if updated != current:
        path.write_text(updated)
        print("tag=" + release["tag_name"])

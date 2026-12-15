"""Render the Tachyon formula from the latest GitHub release."""

import json
from pathlib import Path
import re
import sys


def render(release):
    tag = release["tag_name"]
    if not re.fullmatch(r"v\d+\.\d+\.\d+", tag):
        raise ValueError("Unexpected Tachyon version")
    assets = {asset["name"]: asset["digest"] for asset in release["assets"]}
    homepage = "https://github.com/ch55secake/tachyon"
    lines = [
        "class Tachyon < Formula",
        '  desc "Bootstrap GitHub repositories with consistent defaults"',
        f'  homepage "{homepage}"',
        '  depends_on "gh"',
    ]
    for system, target in [("macos", "darwin"), ("linux", "linux")]:
        lines.extend(["", f"  on_{system} do", "    if Hardware::CPU.arm?"])
        for arch in ("arm64", "amd64"):
            if arch == "amd64":
                lines.append("    else")
            name = f"tachyon_{tag[1:]}_{target}_{arch}.tar.gz"
            digest = assets.get(name)
            if not re.fullmatch(r"sha256:[0-9a-f]{64}", digest or ""):
                raise ValueError(f"Invalid digest for {name}")
            lines.extend([
                f'      url "{homepage}/releases/download/{tag}/{name}"',
                f'      sha256 "{digest[7:]}"',
            ])
        lines.extend(["    end", "  end"])
    return "\n".join(lines) + """

  def install
    bin.install "tachyon"
  end

  test do
    assert_equal "tachyon #{version}", shell_output("#{bin}/tachyon --version").strip
  end
end
"""


if __name__ == "__main__":
    path = Path("Formula/t/tachyon.rb")
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(render(json.load(sys.stdin)))

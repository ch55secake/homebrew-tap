import unittest
from pathlib import Path

from scripts.update_nova import render


class NovaReleaseTests(unittest.TestCase):
    def setUp(self):
        self.formula = Path("Formula/n/nova.rb").read_text()
        self.release = {
            "tag_name": "v999.0.0",
            "assets": [
                {"name": f"nova_999.0.0_{target}.tar.gz", "digest": "sha256:" + str(i) * 64}
                for i, target in enumerate(("linux_arm64", "darwin_amd64", "linux_amd64", "darwin_arm64"))
            ],
        }

    def test_binds_checksums_by_platform_and_is_idempotent(self):
        result = render(self.formula, self.release, "b" * 64)
        self.assertIn('/v999.0.0/contrib/providers/boat.py"\n    sha256 "' + "b" * 64 + '"', result)
        self.assertNotIn("  revision ", result)
        for asset in self.release["assets"]:
            suffix = "/v999.0.0/" + asset["name"]
            self.assertIn(f'{suffix}"\n      sha256 "{asset["digest"][7:]}"', result)
        self.assertEqual(render(result, self.release, "b" * 64), result)

    def test_incomplete_release_is_rejected(self):
        self.release["assets"].pop()
        with self.assertRaisesRegex(ValueError, "darwin_arm64"):
            render(self.formula, self.release, "b" * 64)

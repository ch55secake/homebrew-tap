import unittest

from scripts.update_boatr import render


class BoatrReleaseTests(unittest.TestCase):
    def release(self, version):
        return {
            "tag_name": f"v{version}",
            "assets": [
                {"name": f"boatr_{version}_{target}.tar.gz", "digest": "sha256:" + str(i) * 64}
                for i, target in enumerate(("linux_arm64", "darwin_amd64", "linux_amd64", "darwin_arm64"))
            ],
        }

    def test_first_install_and_upgrade_bind_checksums_by_platform(self):
        first = render(self.release("0.9.0"), "")
        release = self.release("0.10.0")
        updated = render(release, first)
        for asset in release["assets"]:
            self.assertIn(f'/v0.10.0/{asset["name"]}"\n      sha256 "{asset["digest"][7:]}"', updated)
        self.assertEqual(render(release, updated), updated)
        self.assertEqual(render(self.release("0.9.0"), updated), updated)

    def test_incomplete_release_is_rejected(self):
        release = self.release("0.1.0")
        release["assets"].pop()
        with self.assertRaisesRegex(ValueError, "darwin_arm64"):
            render(release, "")

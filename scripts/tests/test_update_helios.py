import unittest

from scripts.update_helios import render


def release(tag):
    return {"tag_name": tag, "assets": [
        {"name": f"Helios-{tag}-aarch64.dmg", "digest": "sha256:" + "a" * 64}
    ]}


class HeliosTests(unittest.TestCase):
    def test_bootstrap_and_upgrades(self):
        first = render("", release("v0.1.9"))
        self.assertIn('sha256 "' + "a" * 64 + '"', first)
        upgraded = render(first, release("v0.1.10"))
        self.assertIn('version "0.1.10"', upgraded)
        for tag in ("v0.1.9", "v0.1.10"):
            self.assertEqual(render(upgraded, release(tag)), upgraded)

    def test_bad_assets(self):
        for assets in ([], [{"name": "Helios-v0.1.0-aarch64.dmg", "digest": None}]):
            with self.assertRaises(ValueError):
                render("", {"tag_name": "v0.1.0", "assets": assets})

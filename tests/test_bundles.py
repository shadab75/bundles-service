import unittest

from app.bundles import night_bundle_gb, price_with_vat


class BundleTests(unittest.TestCase):
    def test_vat_is_added(self):
        self.assertEqual(price_with_vat(100000), 110000)

    def test_price_is_rounded_to_ten_toman(self):
        self.assertEqual(price_with_vat(12345), 13580)

    def test_negative_price_is_rejected(self):
        with self.assertRaises(ValueError):
            price_with_vat(-1)

    def test_night_bundle_doubles_volume(self):
        self.assertEqual(night_bundle_gb(5), 10)


if __name__ == "__main__":
    unittest.main()

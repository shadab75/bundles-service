"""Prices and volumes of the internet bundles shown in the Hamrah-e Man app."""

VAT_PERCENT = 10


def price_with_vat(base_toman: int) -> int:
    """Final price in toman, VAT included, rounded to the nearest 10 toman."""
    if base_toman < 0:
        raise ValueError("price cannot be negative")
    total = base_toman * (100 + VAT_PERCENT) / 100
    return int(round(total / 10.0)) * 10


def night_bundle_gb(daytime_gb: int) -> int:
    """Night bundles give twice the daytime volume."""
    return daytime_gb * 2

"""Obnoví čtyři původní dlaždice na dolní straně Sněhového Údolí."""

from aurora import TYPE, gff_decode, gff_encode


LOWER_TILES = ((7, 1), (8, 1), (7, 2), (8, 2))


def restore_lower_tiles(resources, original):
    key = "draudo", TYPE["are"]
    name, raw = resources[key]
    valley = gff_decode(raw, "latin1")
    stock = gff_decode(original[key][1], "latin1")
    width, height = valley.value("Width"), valley.value("Height")
    if (width, height) != (stock.value("Width"), stock.value("Height")):
        raise ValueError("Předloha Sněhového Údolí má jiné rozměry.")
    tiles = valley.value("Tile_List")
    stock_tiles = stock.value("Tile_List")
    for x, y in LOWER_TILES:
        tiles[y * width + x] = stock_tiles[y * width + x]
    resources[key] = name, gff_encode("are", valley, "latin1")

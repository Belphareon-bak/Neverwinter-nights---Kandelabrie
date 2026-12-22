"""The native runic pendant with an individually colored inlay."""

from io import BytesIO

from PIL import Image, ImageDraw

from aurora import TYPE


COLORS = (
    (228, 70, 85), (76, 222, 129), (208, 156, 96), (90, 146, 242),
    (238, 210, 119), (213, 112, 214), (126, 181, 207), (187, 139, 247),
    (241, 97, 54), (128, 226, 249), (242, 228, 91), (170, 214, 81),
    (96, 188, 192), (248, 147, 63),
)

PENDANT = "iit_midmisc_036"
SIZE = 256
# Points follow the engraved strokes of the original 64-pixel icon.
RUNE_STROKES = (
    ((26.2, 19.2), (29.3, 24.2), (35.8, 33.7)),
    ((29.9, 25.0), (25.1, 28.7), (21.5, 33.7)),
    ((27.0, 20.7), (24.3, 23.8), (24.1, 26.4)),
    ((31.3, 17.4), (34.0, 21.3), (38.2, 25.4)),
    ((31.1, 27.1), (31.7, 31.7), (33.0, 35.1)),
)


def rune_mask(width, opacity):
    mask = Image.new("L", (SIZE * 2, SIZE * 2))
    draw = ImageDraw.Draw(mask)
    for stroke in RUNE_STROKES:
        points = [(round(x * SIZE / 32), round(y * SIZE / 32)) for x, y in stroke]
        draw.line(points, fill=opacity, width=width, joint="curve")
    return mask.resize((SIZE, SIZE), Image.Resampling.LANCZOS)


def stone_icon(game, index):
    with Image.open(BytesIO(game.read(PENDANT, "tga"))) as texture:
        base = texture.convert("RGBA").resize((SIZE, SIZE), Image.Resampling.LANCZOS)
    color = COLORS[index]
    border = tuple(round(channel * .58) for channel in color)
    inlay = tuple(round(channel * .77 + 255 * .23) for channel in color)
    surface = Image.composite(Image.new("RGB", base.size, border), base.convert("RGB"), rune_mask(18, 211))
    surface = Image.composite(Image.new("RGB", base.size, inlay), surface, rune_mask(10, 247))
    surface.putalpha(base.getchannel("A"))
    return surface


def tga(icon):
    data = BytesIO()
    icon.save(data, format="TGA")
    return data.getvalue()


def stone_assets(game, model, index):
    medium = f"iit_midmisc_{model:03d}"
    legacy = f"iit_smlmisc_{model:03d}"
    for name in (medium, legacy):
        if (name, TYPE["tga"]) in game.index or (name, TYPE["dds"]) in game.index:
            raise ValueError(f"Ioun stone appearance {name} is already in use")
    icon = stone_icon(game, index)
    return {
        f"{medium}.tga": tga(icon),
        f"{legacy}.tga": tga(icon.resize((64, 64), Image.Resampling.LANCZOS)),
    }

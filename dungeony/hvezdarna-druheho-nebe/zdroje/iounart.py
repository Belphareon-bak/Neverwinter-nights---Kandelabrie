"""The native runic pendant with an individually colored inlay."""

from io import BytesIO
from struct import Struct

from PIL import Image, ImageDraw

from aurora import TYPE
from module_io import table, table_data


COLORS = (
    (228, 70, 85), (76, 222, 129), (208, 156, 96), (90, 146, 242),
    (238, 210, 119), (213, 112, 214), (126, 181, 207), (187, 139, 247),
    (241, 97, 54), (128, 226, 249), (242, 228, 91), (170, 214, 81),
    (96, 188, 192), (248, 147, 63),
)

PENDANT = "iit_midmisc_036"
VFX_BASE = 1600
ORBIT_MODEL = "vdr_irongreen"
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


def tint_orbit(original, name, color):
    """Recolor the emitters of the installed Ioun effect, retaining its motion."""
    header = Struct("<3I")
    array = Struct("<3I")
    controller = Struct("<IHHHBB")
    uint = Struct("<I")
    rgb = Struct("<3f")
    kind, length, raw_size = header.unpack_from(original)
    if kind or header.size + length + raw_size != len(original):
        raise ValueError("Unexpected binary Ioun duration model")
    model = bytearray(original)
    core = memoryview(model)[header.size:header.size + length]
    root = uint.unpack_from(core, 72)[0]
    pending = [root]
    visited = set()
    components = tuple(channel / 255 for channel in color)
    changed = 0
    while pending:
        node = pending.pop()
        if node in visited or node + 112 > len(core):
            raise ValueError("Invalid Ioun model node tree")
        visited.add(node)
        children, count, _ = array.unpack_from(core, node + 72)
        pending.extend(uint.unpack_from(core, children + index * 4)[0] for index in range(count))
        flags = uint.unpack_from(core, node + 108)[0]
        if not flags & 4:
            continue
        keys, key_count, _ = array.unpack_from(core, node + 84)
        data, floats, _ = array.unpack_from(core, node + 96)
        for index in range(key_count):
            prop, rows, _, start, columns, _ = controller.unpack_from(core, keys + index * controller.size)
            # ColorEnd and ColorStart on emitter nodes, each a static RGB controller.
            if prop in (96, 108) and rows == 1 and columns == 3 and start + 3 <= floats:
                rgb.pack_into(core, data + start * 4, *components)
                changed += 1
    if changed != 8:
        raise ValueError(f"Expected eight Ioun emitter colors, found {changed}")
    encoded = name.encode("ascii")
    original_name = ORBIT_MODEL.encode("ascii")
    if len(encoded) != len(original_name):
        raise ValueError("The Ioun model name must fit the original resource fields")
    return bytes(model).replace(original_name + b"\0", encoded + b"\0")


def orbit_assets(game):
    columns, rows = table(game.read("visualeffects", "2da"))
    active = dict(zip(columns, rows[403].split(), strict=True))
    if active["Imp_Root_M_Node"] != ORBIT_MODEL:
        raise ValueError("The game Ioun effect uses a different duration model")
    original = game.read(ORBIT_MODEL, "mdl")
    assets = {}
    styles = {}
    for index, color in enumerate(COLORS):
        name = f"hvd_iounfx_{index:02}"
        effect = VFX_BASE + index
        if any(value != "****" for value in rows.get(effect, "").split()) or (name, TYPE["mdl"]) in game.index:
            raise ValueError(f"Ioun effect already in use {effect}")
        values = active | {"Label": f"HVD_IOUN_{index:02}", "Imp_Root_M_Node": name}
        rows[effect] = " ".join(values[column] for column in columns)
        styles[index] = f"{effect} 29"
        assets[f"{name}.mdl"] = tint_orbit(original, name, color)
    assets["visualeffects.2da"] = table_data(columns, rows)
    assets["hvd_iounstyle.2da"] = table_data(["VFX", "BaseItem"], styles)
    return assets

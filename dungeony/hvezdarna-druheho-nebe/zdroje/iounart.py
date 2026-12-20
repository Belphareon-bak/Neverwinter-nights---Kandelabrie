"""Faceted crystals and matching one-slot inventory icons for Ithren's stones."""

from io import BytesIO

from PIL import Image, ImageDraw

from art import Material, Mesh
from aurora import TYPE


COLORS = (
    (228, 70, 85), (76, 222, 129), (208, 156, 96), (90, 146, 242),
    (238, 210, 119), (213, 112, 214), (126, 181, 207), (187, 139, 247),
    (241, 97, 54), (128, 226, 249), (242, 228, 91), (170, 214, 81),
    (96, 188, 192), (248, 147, 63),
)

CUTS = {
    1: ((31, 8), (47, 19), (47, 41), (32, 55), (17, 44), (17, 20)),
    2: ((13, 18), (32, 10), (51, 18), (47, 38), (32, 54), (17, 38)),
    3: ((32, 8), (49, 23), (49, 39), (32, 55), (15, 39), (15, 23)),
    4: ((21, 12), (43, 12), (52, 27), (48, 44), (34, 53), (16, 45), (12, 27)),
    5: ((32, 6), (47, 18), (44, 37), (32, 56), (20, 37), (17, 18)),
}

FACET_LIGHT = (1.0, .73, .45, .55, .82, 1.17, 1.23)


def stone_assets(game, model, index, kind):
    name = f"it_smlmisc_{model:03d}"
    if (name, TYPE["mdl"]) in game.index or (f"i{name}", TYPE["tga"]) in game.index:
        raise ValueError(f"Ioun stone appearance {model} is already in use")

    color = COLORS[index]
    outline = CUTS[kind]
    center = (28, 27)
    icon = Image.new("RGBA", (64, 64))
    draw = ImageDraw.Draw(icon)
    draw.arc((6, 23, 58, 52), 186, 356, fill=(197, 194, 172, 132), width=2)
    draw.polygon(outline, fill=(*color, 255), outline=(19, 20, 30, 255), width=3)

    mesh = Mesh()
    for light, point, following in zip(FACET_LIGHT, outline, outline[1:] + outline[:1]):
        shade = tuple(min(255, round(channel * light)) for channel in color)
        draw.polygon((center, point, following), fill=(*shade, 255))
        edge = ((point[0] - 32) * .007, (32 - point[1]) * .007, .10)
        next_edge = ((following[0] - 32) * .007, (32 - following[1]) * .007, .10)
        material = Material(tuple(channel / 255 for channel in shade), "hvd_brass")
        mesh.polygon(material, ((-.027, .035, .21), next_edge, edge))
        mesh.polygon(material, ((0, 0, .012), edge, next_edge))

    gleam = tuple(min(255, channel + 65) for channel in color)
    draw.line((outline[-1], outline[0], outline[1]), fill=(*gleam, 255), width=2)
    draw.line(((center[0] - 5, center[1] + 4), center, outline[0]), fill=(*gleam, 220), width=2)
    draw.arc((6, 23, 58, 52), 12, 153, fill=(237, 215, 164, 196), width=2)
    draw.polygon(((22, 16), (23, 21), (28, 22), (23, 23), (22, 28), (21, 23), (16, 22), (21, 21)),
                 fill=(253, 246, 222, 248))
    data = BytesIO()
    icon.save(data, format="TGA")
    return {
        f"{name}.mdl": mesh.mdl(name).replace(b"classification Other", b"classification Item"),
        f"i{name}.tga": data.getvalue(),
    }

"""Převod referenčních materiálů na difuzní, normálové a odleskové textury Aurora."""

from io import BytesIO
from math import hypot
from pathlib import Path
import re

from PIL import Image, ImageEnhance, ImageFilter


HERE = Path(__file__).resolve().parent / "textury"
RELIEF = {
    # Síla reliéfu a míra odlesku. Železo a bronz odrážejí víc než kámen a příze.
    "er_stone": (2.1, 21), "er_slate": (2.4, 17), "er_cut": (1.3, 26),
    "er_flags": (1.9, 35), "er_grit": (2.5, 23), "er_oak": (1.1, 16),
    "er_iron": (.85, 68), "er_bronze": (.85, 83), "er_red": (.7, 9), "er_linen": (.65, 9),
}
MODEL_BITMAP = re.compile(rb"^  bitmap (er_[a-z]+)$", re.M)


def repeatable(image):
    """Změkči protilehlé okraje, aby šly textury pokládat beze švu v obou osách."""
    width = image.width
    b = 21
    weights = Image.new("L", (b, width))
    weights.putdata([round(128 * (1 - x / (b - 1))**2) for _ in range(width) for x in range(b)])
    for _ in range(2):
        left, right = image.crop((0, 0, b, width)), image.crop((width - b, 0, width, width))
        flip = Image.Transpose.FLIP_LEFT_RIGHT
        image.paste(Image.composite(right.transpose(flip), left, weights), (0, 0))
        image.paste(Image.composite(left.transpose(flip), right, weights.transpose(flip)), (width-b, 0))
        image = image.transpose(Image.Transpose.ROTATE_90)
    return image.transpose(Image.Transpose.ROTATE_180)


def quadrants(filename):
    with Image.open(HERE / filename) as atlas:
        w, h = atlas.size
        for i in range(4):
            x, y = (i % 2)*w//2, (i // 2)*h//2
            sample = atlas.crop((x+2, y+2, x+w//2-2, y+h//2-2)).convert("RGB")
            yield repeatable(sample.resize((512, 512), Image.Resampling.LANCZOS))


def tga(image):
    stream = BytesIO()
    image.save(stream, format="TGA")
    return stream.getvalue()


def detail_maps(image, strength, specular):
    height = image.convert("L").resize((256, 256), Image.Resampling.LANCZOS)
    height = height.filter(ImageFilter.GaussianBlur(.9))
    noise = height.tobytes()
    side = height.width
    normal = bytearray()
    for y in range(side):
        up, center, down = ((y+i) % side * side for i in (-1, 0, 1))
        for x in range(side):
            du = strength*(noise[center+(x-1)%side] - noise[center+(x+1)%side])/127
            dv = strength*(noise[down+x] - noise[up+x])/127
            length = hypot(du, dv, 1.)
            normal.extend(round(127.5*(1+v/length)) for v in (du, dv, 1.))
    gloss = height.point(lambda p: min(255, round(specular * (.66+p/330))))
    return Image.frombytes("RGB", height.size, bytes(normal)), gloss.convert("RGB")


def material_textures():
    ashlar, flags, rock, wood = quadrants("kamen-a-drevo.png")
    iron, bronze, wool, linen = quadrants("kov-a-latka.png")
    flags = ImageEnhance.Brightness(flags).enhance(1.13)
    materials = {
        "er_stone": ImageEnhance.Brightness(ashlar).enhance(1.09),
        "er_flags": flags, "er_grit": rock, "er_oak": wood,
        "er_cinder": ImageEnhance.Brightness(flags).enhance(.78),
        "er_slate": ImageEnhance.Brightness(rock).enhance(.64),
        "er_cut": ImageEnhance.Brightness(flags).enhance(1.13),
        "er_iron": iron, "er_bronze": bronze, "er_red": wool, "er_linen": linen,
    }
    packed = {key + ".tga": tga(image) for key, image in materials.items()}
    for key, (strength, specular) in RELIEF.items():
        normal, gloss = detail_maps(materials[key], strength, specular)
        packed[f"{key}_n.tga"] = tga(normal)
        packed[f"{key}_s.tga"] = tga(gloss)
    packed["er_lamp_glass.tga"] = tga(Image.new("RGB", (32,32), (231,220,192)))
    return packed


def mapped_model(model):
    def render_hint(match):
        bitmap = match[1]
        if bitmap.decode("ascii") not in RELIEF:
            return match[0]
        return (match[0] + b"\n  renderhint NormalAndSpecMapped\n  texture0 " + bitmap +
                b"\n  texture1 " + bitmap + b"_n\n  texture2 " + bitmap + b"_s")

    return MODEL_BITMAP.sub(render_hint, model)

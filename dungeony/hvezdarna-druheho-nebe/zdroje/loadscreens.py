"""Package the observatory illustrations in Aurora's loading-screen texture layout."""

from io import BytesIO
from pathlib import Path

from PIL import Image, ImageEnhance, ImageFilter, ImageOps

from module_io import table, table_data


ILLUSTRATIONS = Path(__file__).with_name("nacitaci-ilustrace")

SCREENS = (
    ("ls_hvd_camp", "01-horsky-tabor.png", ("hvd_camp",)),
    ("ls_hvd_dome", "02-dilny-a-kopule.png", ("hvd_dome",)),
    ("ls_hvd_halls", "03-chodby-clon-a-filtrovna.png", ("hvd_halls", "hvd_service")),
    ("ls_hvd_steps", "04-schody-a-ochozy.png", ("hvd_steps", "hvd_walks")),
    ("ls_hvd_gate", "05-brana-tri-paprsku.png", ("hvd_gate",)),
    ("ls_hvd_temple", "06-ithrenuv-chram.png", ("hvd_top",)),
    ("ls_hvd_rim", "07-vystupova-rimsa.png", ("hvd_rim",)),
    ("ls_hvd_study", "08-pracovna-spravkyne.png", ("hvd_study",)),
    ("ls_hvd_works", "09-dilny-a-servisni-lavka.png", ("hvd_works",)),
)

ART_HEIGHT = 512
ART_WIDTH = 1600
SUBJECT_WIDTH = 1184
COLOR_SAMPLE = Image.Resampling.LANCZOS


def panorama(path):
    with Image.open(path) as source:
        image = source.convert("RGB")
    # Keep the approved composition in the center of the very wide Aurora panel.
    subject = ImageOps.fit(image, (SUBJECT_WIDTH, ART_HEIGHT), method=COLOR_SAMPLE)
    background = ImageOps.fit(image, (ART_WIDTH, ART_HEIGHT), method=COLOR_SAMPLE)
    background = ImageEnhance.Brightness(background.filter(ImageFilter.GaussianBlur(52))).enhance(.58)
    edge = 128
    mask = Image.new("L", (SUBJECT_WIDTH, 1))
    mask.putdata([min(255, min(x, SUBJECT_WIDTH - 1 - x) * 255 // edge) for x in range(SUBJECT_WIDTH)])
    background.paste(subject, ((ART_WIDTH - SUBJECT_WIDTH) // 2, 0), mask.resize(subject.size))
    return background


def targa(image):
    with BytesIO() as data:
        image.save(data, format="TGA")
        return data.getvalue()


def textures(image):
    # The stock GUI draws the left half from the lower portion and the right
    # half from the upper portion. The overlapping pixels keep the seam clean.
    atlas = Image.new("RGB", (1024, 1024))
    atlas.paste(image.crop((576, 0, ART_WIDTH, ART_HEIGHT)), (0, 0))
    atlas.paste(image.crop((0, 0, 1024, ART_HEIGHT)), (0, ART_HEIGHT))
    preview = Image.new("RGB", (128, 64))
    preview.paste(image.resize((118, 38), COLOR_SAMPLE), (5, 13))
    return targa(atlas), targa(preview)


def loading_screens(game):
    columns, rows = table(game.read("loadscreens", "2da"))
    new_ids = {}
    assets = {}
    for screen_id, (resref, source, areas) in enumerate(SCREENS, start=max(rows) + 1):
        row = dict(Label=resref.upper(), ScriptingName=f"AREA_TRANSITION_{resref[3:].upper()}",
                   BMPResRef=resref)
        rows[screen_id] = " ".join(row.get(column, "****") for column in columns)
        atlas, preview = textures(panorama(ILLUSTRATIONS / source))
        assets[f"{resref}.tga"] = atlas
        assets[f"{resref}s.tga"] = preview
        for area in areas:
            if area in new_ids:
                raise ValueError(f"{area} has two loading screens")
            new_ids[area] = screen_id
    assets["loadscreens.2da"] = table_data(columns, rows)
    return new_ids, assets

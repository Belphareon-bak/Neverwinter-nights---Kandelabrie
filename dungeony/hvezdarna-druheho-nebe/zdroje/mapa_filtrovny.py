"""Vykresli původní vedení a pět skutečných variant Filtrovny světla."""

from pathlib import Path
import sys

from PIL import Image, ImageDraw, ImageFont

from opticky_plan import (
    B, G, R, WHITE, FEED_RAY, FILTER_ROOM, MIXING_ROOM, OLD_BLUE_PATH, OLD_WHITE_PATH,
    ORIGINAL_SETUP, OPTICS, OUTLET, OPTICAL_SLOT, PILOT_IRIS, REPAIR_LAYOUTS, RUBBLE, WHITE_TO_RUBBLE,
    BLUE_TO_RUBBLE, check_ray_paths, check_solution, minimum_turns,
)


FONT = Path("/usr/share/fonts/truetype/dejavu")
COLORS = {WHITE: "#F5EDD8", R: "#FF777B", G: "#6EE5A4", B: "#79AFFA", R | B: "#EA75DF"}
ROOM = "#253247"
INK = "#EAF1FC"
MUTED = "#B3C5DF"
ROMAN = ("I", "II", "III")
LABELS = (
    "Z1", "Z2", "Hranol", "Červené zrcadlo", "Zelené zrcadlo", "Modré zrcadlo",
    "Směšovač", "Zelená pojistka", "Výstup", "Mezilehlé zrcadlo Z1b",
    "Červený obchvat", "Modrý obchvat", "Rozřazovací zrcadlo", "Předávací zrcadlo",
)


def font(size, bold=False):
    return ImageFont.truetype(str(FONT / ("DejaVuSans-Bold.ttf" if bold else "DejaVuSans.ttf")), size)


def label(draw, point, text, size, color=INK, bold=False, anchor=None):
    draw.text(point, text, font=font(size, bold), fill=color, anchor=anchor)


def map_panel(draw, origin, layout, number=None):
    left, top = origin
    title = f"Varianta {number}" if number else "Původní cesta před sesuvem"
    label(draw, (left + 26, top + 22), title, 30, bold=True)
    if number:
        description = f"Nejkratší řešení z výchozí polohy  ·  {minimum_turns(layout)} otočení"
    else:
        description = "Dva přímé průchody dnes končí v závalu"
    optics = layout.optics if number else OPTICS
    marks = layout.solution if number else ORIGINAL_SETUP
    label(draw, (left + 26, top + 64), description, 19, MUTED)

    def pos(point):
        x, y = point
        return left + 31 + (x - 11.3) * 18.1, top + 104 + (42.9 - y) * 17.4

    def ray(hue, points, *, dash=False):
        color = COLORS[hue]
        points = list(map(pos, points))
        if dash:
            for (x, y), (a, b) in zip(points, points[1:]):
                for step in range(0, 20, 2):
                    draw.line(((x+(a-x)*step/20, y+(b-y)*step/20),
                               (x+(a-x)*(step+1)/20, y+(b-y)*(step+1)/20)),
                              fill=color, width=5)
        else:
            draw.line(points, fill="#131C2C", width=11, joint="curve")
            draw.line(points, fill=color, width=5, joint="curve")

    for boundary in (MIXING_ROOM, FILTER_ROOM):
        draw.polygon([pos(point) for point in boundary], fill=ROOM, outline="#617592", width=2)
    for boundary in RUBBLE:
        draw.polygon([pos(point) for point in boundary], fill="#5D525C", outline="#CDA698", width=2)
    label(draw, pos((38.7, 40.3)), "FILTROVNA", 17, MUTED, anchor="mm")
    label(draw, pos((12.8, 27.1)), "SÁL SKLÁDÁNÍ", 17, MUTED)
    draw.line((pos((31.5, OPTICAL_SLOT[1])), pos((33., OPTICAL_SLOT[1]))), fill="#B3C4DB", width=11)
    ray(WHITE, FEED_RAY)
    for index, (optic, mark) in enumerate(zip(optics, marks, strict=True), 1):
        if not number and index in (1, 2, 6):
            continue
        for color, points in optic.aims[mark].rays:
            ray(color or R | B, points)
    if number is None:
        ray(WHITE, OLD_WHITE_PATH, dash=True)
        ray(B, OLD_BLUE_PATH, dash=True)
        for point in (WHITE_TO_RUBBLE[-1], BLUE_TO_RUBBLE[-1]):
            x, y = pos(point)
            draw.line((x - 7, y - 7, x + 7, y + 7), fill="#FFD2AE", width=4)
            draw.line((x + 7, y - 7, x - 7, y + 7), fill="#FFD2AE", width=4)
    for index, optic in enumerate(optics, 1):
        x, y = pos(optic.center)
        draw.ellipse((x-11, y-11, x+11, y+11), fill="#101825", outline=INK, width=2)
        label(draw, (x, y), str(index), 15, bold=True, anchor="mm")
    for point, key in ((OUTLET, R | B), (PILOT_IRIS, G)):
        x, y = pos(point)
        draw.ellipse((x - 6, y - 6, x + 6, y + 6), fill=COLORS[key])
    label(draw, (left + 26, top + 511), "Nastavení", 20, MUTED)
    for index, mark in enumerate(marks):
        x = left + 153 + index * 37
        label(draw, (x, top + 506), str(index + 1), 15, MUTED, anchor="mm")
        label(draw, (x, top + 532), ROMAN[mark], 23, bold=True, anchor="mm")


def draw(destination):
    count = f"{check_solution():,}".replace(",", " ")
    check_ray_paths()
    image = Image.new("RGB", (2148, 1504), "#101725")
    canvas = ImageDraw.Draw(image)
    label(canvas, (32, 30), "Filtrovna světla · cestou k Poslední lucerně", 47, bold=True)
    label(canvas, (35, 95), f"Pět variant se 14 ovladači, každá s jediným řešením. Ověřeno {count} kombinací.",
          25, MUTED)
    for i, layout in enumerate((*REPAIR_LAYOUTS, REPAIR_LAYOUTS[0])):
        x, y = 30 + (i % 3) * 704, 145 + (i // 3) * 564
        canvas.rounded_rectangle((x, y, x + 682, y + 548), 18, fill="#1B2538", outline="#344863", width=2)
        map_panel(canvas, (x, y), layout, i + 1 if i < len(REPAIR_LAYOUTS) else None)
    for i, name in enumerate(LABELS, 1):
        x, y = 38 + ((i - 1) % 3) * 345, 1282 + ((i - 1) // 3) * 38
        label(canvas, (x, y), f"{i}. {name}", 22, bold=True)
    label(canvas, (1070, 1282), "Červený a modrý kanál vytvoří purpurovou.", 23, COLORS[R | B])
    label(canvas, (1070, 1320), "Zelený paprsek otevře clonu přes čidlo Slunce.", 23, COLORS[G])
    label(canvas, (1070, 1358), "Správný výstup rozsvítí purpurovou i zelenou kontrolku.", 23, MUTED)
    image.save(destination, optimize=True)
    for number, layout in enumerate(REPAIR_LAYOUTS, 1):
        print(number, " | ".join(ROMAN[mark] for mark in layout.solution))


if __name__ == "__main__":
    draw(Path(sys.argv[1]))

#!/usr/bin/env python3
"""Vytvoř editovatelný Kartograf a přehled pro konkrétní sestavený MOD."""

import argparse
from html import escape
from pathlib import Path
import sys
from tempfile import TemporaryDirectory

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from postav import CONFIG, TYPE, gff_decode, gff_encode, lst, read_archive, write_archive


LABELS = {
    "desk": ("Registr", "point"),
    "entry": ("Příchod výpravy", "point"),
    "attack": ("Nástup útočníků", "point"),
    "defend": ("Nástup stráže", "point"),
    "claim": ("Schrána otisků", "point"),
    "goal": ("Místo obsazení schrány NPC", "point"),
    "cage": ("Klec komisaře", "point"),
    "prison": ("Stráž zajatce", "point"),
    "scribe": ("Stanoviště komisaře", "point"),
    "loot": ("Truhla hlídky", "point"),
}
TEMPLE = "lyc_chramlloth"
NEIGHBORS = ("lyc_yueathindryn", "lyc_drowstraz")


def points():
    intro, *register = CONFIG["intro"]
    areas = {intro: {"desk": register, "entry": [19.0, 15.0, 0.0, 180]}}
    for area, *point in CONFIG["notices"]:
        x, y, z, direction = point
        areas[area] = {"desk": point, "entry": [x + 1.8, y + 1.2, z, direction]}
    for faction in CONFIG["factions"]:
        areas[faction["area"]] = faction["places"]
    patrol = CONFIG["patrol"]
    areas[patrol["area"]] = patrol["places"]
    return areas


def extract(module, subset, areas):
    header, local, entries = read_archive(module)
    ifo = gff_decode(entries["module", TYPE["ifo"]][1], "latin1")
    ifo.fields["Mod_Area_list"] = lst([row for row in ifo.value("Mod_Area_list")
                                      if row.value("Area_Name") in areas])
    entries["module", TYPE["ifo"]] = "module", gff_encode("IFO", ifo, "latin1")
    subset_entries = {key: value for key, value in entries.items()
                      if key[1] not in {TYPE["are"], TYPE["git"], TYPE["gic"]} or key[0] in areas}
    with subset.open("wb") as stream:
        write_archive(stream, header, local, subset_entries)


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    for argument in ("module", "kartograf", "game", "profile", "output"):
        cli.add_argument(f"--{argument}", required=True, type=Path)
    args = cli.parse_args()
    sys.path.insert(0, str(args.kartograf.resolve()))
    from PyQt5.QtWidgets import QApplication
    from atlas_layout import arrange
    from document import Mark, Target, load_project, save_project
    from drawing import export_pdf, export_png
    from nwn_import import add_mark, import_module, locate

    app = QApplication([])
    placements = points()
    included = {*placements, *NEIGHBORS}
    args.output.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(prefix="kf-maps-") as directory:
        subset = Path(directory) / args.module.name
        extract(args.module, subset, included)
        project, _ = import_module(subset, args.game, args.profile, tile_details=False)
    intro = CONFIG["intro"][0]
    for key, area in project.areas.items():
        for label, (x, y, z, direction) in placements.get(key, {}).items():
            title, style = LABELS[label]
            where = x / 10.0, area.rows - y / 10.0
            note = f"{x:.1f}, {y:.1f}, {z:.1f} m · natočení {direction}°"
            add_mark(area, locate(area, where), "label", Mark(style, name=title, note=note))
    event_destinations = {CONFIG["patrol"]["area"], *(row["area"] for row in CONFIG["factions"] if not row["pgs"])}
    for dest in placements:
        if dest == intro:
            continue
        for source, target in ((intro, dest), (dest, intro)):
            from_area, to_area = project.areas[source], project.areas[target]
            x, y, _, _ = placements[source]["desk"]
            tx, ty, _, _ = placements[target]["entry"]
            origin = x / 10.0, from_area.rows - y / 10.0
            arrival = tx / 10.0, to_area.rows - ty / 10.0
            if target in event_destinations:
                condition = "Aktivní výpad, záchrana nebo hlídka podle registru."
            else:
                condition = "Přesun přes registr."
            add_mark(from_area, locate(from_area, origin), "link",
                     Mark("exit", name=to_area.name, note=condition, target=Target(target, *locate(to_area, arrival)),
                          origin_xy=origin, arrival_xy=arrival))
    project.atlas = arrange(project, project.areas)
    path = args.output / "Frakcni valky.kartograf"
    save_project(project, path)
    assert set(load_project(path).areas) == included
    export_pdf(project, list(project.areas.values()), args.output / "Pudorysy.pdf", grid=True, legend=True)
    sections = []
    toc = []
    for key, area in project.areas.items():
        export_png(project, area, args.output / (key + ".png"), pixels=45, grid=True, legend=True)
        title = escape(area.name)
        toc.append(f'<a href="#{key}">{title}</a>')
        rows = "\n".join(f"<tr><th>{LABELS[label][0]}</th><td>{x:.1f}, {y:.1f}, {z:.1f}</td><td>{direction}°</td></tr>"
                         for label, (x, y, z, direction) in placements.get(key, {}).items())
        detail = f"<table><tr><th>Bod</th><th>X, Y, Z (m)</th><th>Směr</th></tr>{rows}</table>" if rows else ""
        if key == TEMPLE:
            detail += ('<p>Jižní dveře K1 vedou do <a href="#lyc_yueathindryn">Yueathindry´nnu</a>. '
                       'Dvě dveře na severním schodišti ústí do sousedního '
                       '<a href="#lyc_drowstraz">chrámu Lloth</a>.</p>')
        if key in NEIGHBORS:
            detail += f'<p>Zpět do <a href="#{TEMPLE}">sídla Olathů</a> původními dveřmi.</p>'
        sections.append(f'<details id="{key}"><summary>{title}</summary>'
                        f'<img src="{key}.png" alt="Půdorys – {title}">'
                        f'{detail}<p><a href="#{intro}">Zobrazit registr ve vstupní síni v mapě</a></p></details>')
    html = """<!doctype html><html lang="cs"><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Napojení a půdorysy · Frakční války</title>
<style>
body{background:#141c20;color:#ede8d7;font:17px system-ui;margin:2.5rem auto;padding:0 1rem;max-width:75rem}
a{color:#efc684}nav{display:flex;flex-wrap:wrap;gap:.6rem 1.2rem}details{margin:1rem 0;background:#243138;padding:1rem}
summary{cursor:pointer;font-size:1.15rem;font-weight:bold}img{display:block;max-width:100%;margin:1rem 0}
td,th{text-align:left;padding:.4rem;border-bottom:1px solid #48545a}
</style>
<h1>Napojení a půdorysy</h1>
<p>Válečné registry vedou na obě městské základny a vracejí do vstupní síně.
Výpad, záchrana a hlídka zpřístupní odpovídající bojiště včetně sídla Olathů.
Tabulky ukazují body frakčního systému a přesuny z registru. Původní dveře a přechody jsou vyznačené v půdorysech.
Jedno pole odpovídá 10 metrům. Sever je nahoře.</p>
<nav>@TOC@</nav>
@SECTIONS@
<script>
function reveal(){const section=document.getElementById(location.hash.slice(1));if(section){section.open=true;section.scrollIntoView()}}
addEventListener('hashchange',reveal);reveal()
</script></html>"""
    (args.output / "napojeni-a-pudorysy.html").write_text(
        html.replace("@TOC@", "\n".join(toc)).replace("@SECTIONS@", "\n".join(sections)))
    print(f"{len(project.areas)} oblastí · {path}")
    app.quit()


if __name__ == "__main__":
    main()

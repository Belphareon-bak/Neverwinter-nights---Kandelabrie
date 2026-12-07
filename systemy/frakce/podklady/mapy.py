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
    "desk": ("Místní gildmistr", "point"),
    "entry": ("Příchod přes gildmistra", "point"),
    "attack": ("Nástup NPC a stanoviště žoldáků", "point"),
    "defend": ("Nástup obránců schrány", "point"),
    "claim": ("Schrána otisků", "point"),
    "goal": ("Místo obsazení schrány NPC", "point"),
    "cage": ("Klec komisaře", "point"),
    "prison": ("Stráž zajatce", "point"),
    "scribe": ("Stanoviště komisaře", "point"),
    "loot": ("Truhla hlídky", "point"),
}
TEMPLE = "lyc_chramlloth"
NEIGHBORS = {
    "bobrihorymest001": "doustrkam2",
    "vetrov002": "ar_vetrov_dvur",
    "ar_vetrov_dvur": "vetr_hrad",
    "vetr_hrad": "vetr_jednm",
    "odpadlici": "doupstrkam1",
    "lyc_yueathindryn": TEMPLE,
    "lyc_drowstraz": TEMPLE,
}


def points():
    areas = {faction["area"]: faction["places"] for faction in CONFIG["factions"]}
    patrol = CONFIG["patrol"]
    areas[patrol["area"]] = patrol["places"]
    return areas


def raid_gates(module, placements):
    _, _, entries = read_archive(module)
    gates = []
    for faction in CONFIG["factions"]:
        city = faction["city"]
        rows = gff_decode(entries[city["area"], TYPE["git"]][1], "latin1").value("WaypointList")
        for gate in city["gates"]:
            tag = f"kf_gin{len(gates) + 1}"
            arrival = next(row for row in rows if row.value("Tag") == tag)
            end = tuple(arrival.value(axis) for axis in ("XPosition", "YPosition", "ZPosition"))
            gates.append((gate, city["area"], end))
            for slot, pos in enumerate(gate["guards"], 1):
                label = f"{city['name']} {slot} · {gate['name']}"
                placements.setdefault(city["area"], {})[label] = pos
    return gates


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
    guilds = {faction["area"]: faction["places"] for faction in CONFIG["factions"]}
    gates = raid_gates(args.module, placements)
    included = {*placements, *NEIGHBORS, *(gate["from"] for gate, _, _ in gates)}
    args.output.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(prefix="kf-maps-") as directory:
        subset = Path(directory) / args.module.name
        extract(args.module, subset, included)
        project, _ = import_module(subset, args.game, args.profile, tile_details=False)
    road = CONFIG["patrol"]["area"]
    for key, area in project.areas.items():
        for label, (x, y, z, direction) in placements.get(key, {}).items():
            title, style = LABELS.get(label, (label, "point"))
            if key == road and label == "desk":
                title = "Hlášení zvědů a návrat"
            where = x / 10.0, area.rows - y / 10.0
            note = f"{x:.1f}, {y:.1f}, {z:.1f} m · natočení {direction}°"
            add_mark(area, locate(area, where), "label", Mark(style, name=title, note=note))
    for gate, city, end in gates:
        source = project.areas[gate["from"]]
        target = project.areas[city]
        x, y, z, _ = gate["outside"]
        origin = x / 10.0, source.rows - y / 10.0
        arrival = end[0] / 10.0, target.rows - end[1] / 10.0
        note = f"Vstup hráčského výpadu · {gate['name']} · {x:.1f}, {y:.1f}, {z:.1f} m"
        add_mark(source, locate(source, origin), "link",
                 Mark("exit", name=gate["name"], note=note, target=Target(city, *locate(target, arrival)),
                      origin_xy=origin, arrival_xy=arrival))
        add_mark(target, locate(target, arrival), "label",
                 Mark("point", name=f"Nástup družiny · {gate['name']}",
                      note=f"{end[0]:.1f}, {end[1]:.1f}, {end[2]:.1f} m"))
    for source in [*guilds, road]:
        for target in [*guilds, road]:
            if source == target:
                continue
            from_area, to_area = project.areas[source], project.areas[target]
            x, y, _, _ = placements[source]["desk"]
            tx, ty, _, _ = placements[target]["entry"]
            origin = x / 10.0, from_area.rows - y / 10.0
            arrival = tx / 10.0, to_area.rows - ty / 10.0
            condition = "Přesun na záchranu zajatce nebo zpět přes gildmistra."
            if target == road:
                condition = "Přesun na aktivní hlídku od vlastního gildmistra."
            elif source == road:
                condition = "Návrat k vlastnímu gildmistrovi od hlášení zvědů."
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
        rows = "\n".join(
            f"<tr><th>{escape('Hlášení zvědů' if key == road and label == 'desk' else LABELS.get(label, (label,))[0])}</th>"
            f"<td>{x:.1f}, {y:.1f}, {z:.1f}</td><td>{direction}°</td></tr>"
            for label, (x, y, z, direction) in placements.get(key, {}).items())
        detail = f"<table><tr><th>Bod</th><th>X, Y, Z (m)</th><th>Směr</th></tr>{rows}</table>" if rows else ""
        for gate, city, end in gates:
            title_gate = escape(gate["name"])
            if key == gate["from"]:
                detail += f'<p>Výpad · {title_gate} → <a href="#{city}">{escape(project.areas[city].name)}</a>.</p>'
            elif key == city:
                detail += (f'<p>Nástup · <a href="#{gate["from"]}">{title_gate}</a>'
                           f' · {end[0]:.1f}, {end[1]:.1f}, {end[2]:.1f} m.</p>')
        if key == TEMPLE:
            detail += ('<p>Jižní dveře K1 vedou do <a href="#lyc_yueathindryn">Yueathindry´nnu</a>. '
                       'Dvě dveře na severním schodišti ústí do sousedního '
                       '<a href="#lyc_drowstraz">chrámu Lloth</a>.</p>')
        if key in NEIGHBORS:
            target = NEIGHBORS[key]
            detail += f'<p>Původní cesta ke schráně pokračuje do <a href="#{target}">{escape(project.areas[target].name)}</a>.</p>'
        elif key != TEMPLE:
            for neighbor, target in NEIGHBORS.items():
                if key == target:
                    detail += f'<p>Původní přístup vede z oblasti <a href="#{neighbor}">{escape(project.areas[neighbor].name)}</a>.</p>'
        sections.append(f'<details id="{key}"><summary>{title}</summary>'
                        f'<img src="{key}.png" alt="Půdorys – {title}">'
                        f'{detail}</details>')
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
<p>V každém ze čtyř sídel lze zahájit výpad u místního gildmistra. Družina jde po cestách K1 k jedné z bran
držitele otisku a projde přes městskou stráž. Od brány ke schráně pokračuje původními přechody.
Tabulky ukazují příchody, stráže i cíle výpadu.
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

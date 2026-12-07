#!/usr/bin/env python3
"""Vytvoř dočasný MOD s ověřovacími skripty v soukromém profilu."""

import argparse
from pathlib import Path
from shutil import copy2
import sys
from tempfile import TemporaryDirectory

HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent))
from postav import compile_scripts
from aurora import EXT, erf_encode, erf_index, gff_decode, gff_encode, ref


def build(module, game, compiler, output, mode):
    resources={key+"."+EXT[kind]:content for (key,kind),content in erf_index(module).items()}
    ifo=gff_decode(resources["module.ifo"])
    hook,script={
        "server": ("Mod_OnModLoad","er_probe"),
        "client": ("Mod_OnPlrChat","er_qa"),
    }[mode]
    ifo.fields[hook]=ref(script)
    with TemporaryDirectory(prefix="er-qa-nss-") as workdir:
        work=Path(workdir)
        if mode=="server":
            for include in ("er_core.nss","er_measure.nss"):
                (work/include).write_text(resources[include].decode("cp1250"))
        copy2(HERE/(script+".nss"),work/(script+".nss"))
        compile_scripts(resources,game,compiler,work)
    resources["module.ifo"]=gff_encode("IFO",ifo)
    output.write_bytes(erf_encode(resources))


if __name__=="__main__":
    cli=argparse.ArgumentParser(description=__doc__)
    cli.add_argument("mode",choices=("client","server"))
    for field in ("module","game","compiler","output"):
        cli.add_argument("--"+field,type=Path,required=True)
    args=cli.parse_args()
    build(args.module,args.game,args.compiler,args.output,args.mode)

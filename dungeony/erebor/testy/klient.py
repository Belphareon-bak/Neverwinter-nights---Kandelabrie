#!/usr/bin/env python3
"""Spusť soukromou relaci NWN:EE pro snímky a zkoušku průchodů."""

import importlib.util
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(HERE))
from profil import prepare


if __name__ == "__main__":
    source = HERE.parents[1] / "systemy/frakce/testy/klient.py"
    spec = importlib.util.spec_from_file_location("nwn_x11", source)
    client = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(client)
    client.prepare = lambda mod, hak, profile, **kwargs: prepare(mod, hak, profile, snapshot=True, **kwargs)
    client.main()

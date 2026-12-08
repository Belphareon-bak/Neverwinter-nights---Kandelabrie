#!/usr/bin/env python3
"""Model rozdělení útoků, držby a obnovy. Boj má odhadnutou pravděpodobnost."""

from collections import Counter
import json
from pathlib import Path
from random import Random

CONFIG = json.loads((Path(__file__).resolve().parents[1] / "svet.json").read_text())
BALANCE = CONFIG["balance"]
FACTIONS = range(1, len(CONFIG["factions"]) + 1)
RAIDERS = {3, 4, 5}
CAP = 3


def choose(rng, owners, previous, captive, present):
    pairs = []
    for attacker in FACTIONS:
        if attacker in present:
            continue
        for defender in FACTIONS:
            if attacker == defender or (captive and (defender not in owners or owners.count(attacker) >= CAP)):
                continue
            score = 5 * (owners.count(defender) - owners.count(attacker)) + rng.randrange(13)
            score -= 5 * (attacker == previous[0]) + 3 * (defender == previous[1])
            if attacker in RAIDERS and rng.randrange(3) == 0:
                score += 4
            pairs.append((score, attacker, defender))
    if not pairs:
        return None
    _, attacker, defender = max(pairs, key=lambda pair: pair[0])
    relic = next((idx for idx, owner in enumerate(owners, 1) if owner == defender), 0)
    if owners.count(attacker) >= CAP or (
        not captive and ((attacker in RAIDERS and rng.randrange(2) == 0) or rng.randrange(4) == 0)
    ):
        relic = 0
    return attacker, defender, relic


def run(salt, watch_policy):
    outcomes = Counter()
    for seed in range(120):
        rng = Random(seed + salt * 1000)
        owners = list(FACTIONS)
        supplies = [0] + [BALANCE["initial_supply"]] * len(FACTIONS)
        guards = [0] * (len(FACTIONS) + 1)
        previous = (0, 0)
        capture_left = 0
        captive_side = 0
        for round_id in range(160):
            present = {1} if (seed + round_id) % 4 == 0 else set()
            for side in watch_policy:
                cost = BALANCE["watch_cost"]
                free_to_recruit = not capture_left or side != captive_side
                if free_to_recruit and supplies[side] >= cost and guards[side] < BALANCE["max_watch"]:
                    supplies[side] -= cost
                    guards[side] += 1
            raid = choose(rng, owners, previous, capture_left, present)
            if raid is None:
                outcomes["pauza"] += 1
                capture_left = max(0, capture_left - 1)
                continue
            attacker, defender, relic = raid
            assert attacker != defender and attacker not in present
            assert (relic and owners[relic - 1] == defender) or (not relic and not capture_left)
            counts = {side: owners.count(side) for side in FACTIONS}
            invaders = 3 + (counts[defender] - counts[attacker] > 1 or relic == 0)
            defenders = 2 + max(guards[defender], int(counts[defender] >= 2))
            # Krátký odhad pro porovnání režimů. Jednotky i zásahy v enginu se liší.
            probability = min(0.90, max(0.10, 0.48 + 0.14 * (invaders - defenders)))
            outcomes[f"výpady strany {attacker}"] += 1
            if rng.random() < probability:
                guards[defender] = max(0, guards[defender] - 1)
                if relic:
                    owners[relic - 1] = attacker
                    outcomes["přesuny otisku"] += 1
                else:
                    capture_left = 5
                    captive_side = defender
                    outcomes["zajetí"] += 1
            else:
                outcomes["odraženo"] += 1
            for side in (attacker, defender):
                supplies[side] = min(BALANCE["max_supply"], supplies[side] + BALANCE["resolution_supply"])
            previous = (attacker, defender)
            capture_left = max(0, capture_left - 1)
            assert len(owners) == len(CONFIG["relics"]) and set(owners) <= set(FACTIONS)
            assert all(0 <= supplies[i] <= BALANCE["max_supply"] for i in FACTIONS)
            assert all(0 <= guards[i] <= BALANCE["max_watch"] for i in FACTIONS)
            assert max(Counter(owners).values()) <= CAP
            for side in FACTIONS:
                holdings = owners.count(side)
                outcomes[f"spolek {side} · kol s {holdings} otisky"] += 1
    return dict(sorted(outcomes.items()))


if __name__ == "__main__":
    print(json.dumps({
        "kola na scénář": 120 * 160,
        "bez placených stráží": run(3, ()),
        "Kandahár doplňuje stráže": run(3, (1,)),
        "oba hratelné spolky doplňují stráže": run(3, (1, 2)),
    }, ensure_ascii=False, indent=2))

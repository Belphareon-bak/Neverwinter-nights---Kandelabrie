"""Snow shelf and furnishings for the camp on the Kandelábrie approach."""

from math import hypot


# The lean-to spans 7.6 × 5.6 m. The floor under it blends into the
# irregular bank so the posts and supplies sit on the same snow shelf.
SHELTER_X = 115.30
SHELTER_Y = 80.35
STORAGE_CLUTTER = {
    "Výpravní bedna",
    "Bedna s čerstvými zásobami",
    "Výbava připravená k odnosu",
    "Svazek náhradního lana",
}


def smoothstep(t):
    t = min(1., max(0., t))
    return t * t * (3. - 2. * t)


def shelter_bank(x, y, ground):
    distance = hypot((x - SHELTER_X) / 1.38, y - SHELTER_Y)
    shelf = 1. - smoothstep((distance - 4.25) / 8.5)
    # Leave the existing climb clear to the west and level the shelter's earth.
    path = (1. - smoothstep((x - 110.7) / 3.6)) * smoothstep((y - 81.) / 7.)
    return ground + (71.6 - ground) * shelf * (1. - path)

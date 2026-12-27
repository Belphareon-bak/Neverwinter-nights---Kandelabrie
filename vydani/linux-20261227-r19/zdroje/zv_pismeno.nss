const string ZV_LETTERS = "golem";

void ZVRespawnHatch(string blueprint, location at)
{
    CreateObject(OBJECT_TYPE_PLACEABLE, blueprint, at);
}

int ZVIsComplete(object door, string current)
{
    int i;
    for (i = 0; i < GetStringLength(ZV_LETTERS); ++i)
    {
        string letter = GetSubString(ZV_LETTERS, i, 1);
        if (letter != current && !GetLocalInt(door, "pismeno" + letter)) return FALSE;
    }
    return TRUE;
}

void ZVFinish(object door, object pc)
{
    SetLocked(door, FALSE);
    int i;
    for (i = 0; i < GetStringLength(ZV_LETTERS); ++i)
        DeleteLocalInt(door, "pismeno" + GetSubString(ZV_LETTERS, i, 1));
    SendMessageToPC(pc, "Složil jsi GOLEM. Dveře ke kupoli povolily a získáváš klíč od pokladu.");

    object point = GetWaypointByTag("Szvklicnik");
    if (!GetIsObjectValid(point)) return;
    object guard = CreateObject(OBJECT_TYPE_CREATURE, "zvklicnik", GetLocation(point));
    if (GetIsObjectValid(guard))
        ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_FNF_SUMMON_GATE), guard);
}

void ZVAcceptLetter(object hatch, object stone, object pc, string letter)
{
    if (!GetIsPC(pc) || GetStringLowerCase(GetTag(stone)) != "zvkamen" + letter ||
        GetLocalInt(hatch, "zv_taken")) return;
    object door = GetObjectByTag("ZelVezKopule");
    if (!GetIsObjectValid(door)) return;

    int complete = ZVIsComplete(door, letter);
    if (complete && !GetIsObjectValid(CreateItemOnObject("zvklic", pc)))
    {
        SendMessageToPC(pc, "Klíč se nepodařilo vydat. Uvolni si místo v inventáři a zkus vložit kámen znovu.");
        return;
    }

    SetLocalInt(hatch, "zv_taken", TRUE);
    SetLocalInt(door, "pismeno" + letter, TRUE);
    string blueprint = GetResRef(hatch);
    location at = GetLocation(hatch);
    AssignCommand(GetArea(hatch), DelayCommand(1800.0, ZVRespawnHatch(blueprint, at)));
    ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_IMP_FLAME_M), hatch);
    DestroyObject(stone);
    DestroyObject(hatch);
    if (complete) ZVFinish(door, pc);
}

void ZVHatchDisturbed(string letter)
{
    if (GetInventoryDisturbType() == INVENTORY_DISTURB_TYPE_ADDED)
        ZVAcceptLetter(OBJECT_SELF, GetInventoryDisturbItem(), GetLastDisturbed(), letter);
}

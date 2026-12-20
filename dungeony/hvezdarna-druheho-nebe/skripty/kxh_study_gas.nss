int KXH_StudyGasActive(object door)
{
    return GetIsTrapped(door) && GetTrapActive(door);
}

void KXH_ClearStudyGas(object door)
{
    SetLocalInt(door, "kxh_gas_cycle", GetLocalInt(door, "kxh_gas_cycle") + 1);
    DeleteLocalInt(door, "kxh_gas_lingering");
}

void KXH_StopStudyGas(object door)
{
    KXH_ClearStudyGas(door);
    if (!GetIsTrapped(door)) return;
    SetTrapDetectable(door, FALSE);
    SetTrapActive(door, FALSE);
    object pc = GetFirstPC();
    while (GetIsObjectValid(pc))
    {
        SetTrapDetectedBy(door, pc, FALSE);
        pc = GetNextPC();
    }
}

void KXH_SetStudyFloorTraps(int rear, int armed)
{
    string prefix = rear ? "kxh_rear_" : "kxh_study_";
    int index;
    for (index = 0; index < 2; ++index)
    {
        object trap = GetObjectByTag(prefix + (index ? "frost" : "elec"));
        if (!GetIsTrapped(trap)) continue;
        SetTrapActive(trap, armed);
        SetTrapDetectable(trap, armed);
        if (armed) continue;
        object pc = GetFirstPC();
        while (GetIsObjectValid(pc))
        {
            SetTrapDetectedBy(trap, pc, FALSE);
            pc = GetNextPC();
        }
    }
}

void KXH_BypassStudyTraps(object door)
{
    if (!GetIsObjectValid(door)) return;
    KXH_SetStudyFloorTraps(GetLocalInt(door, "kxh_inside") < 0, FALSE);
    KXH_StopStudyGas(door);
}

void KXH_SetStudyCover(int closed)
{
    object roof = GetObjectByTag("kxh_study_roof");
    if (GetIsObjectValid(roof))
        SetObjectVisualTransform(roof, OBJECT_VISUAL_TRANSFORM_TRANSLATE_Z, closed ? 0.0 : -20.0);
}

void KXH_ResetStudyCover()
{
    KXH_SetStudyCover(!GetIsOpen(GetObjectByTag("kxh_study_door")) &&
                      !GetIsOpen(GetObjectByTag("kxh_rear_door")));
}

int KXH_InStudyGas(vector point, int rear)
{
    if (rear)
        return point.y >= 48.55 && point.y <= 83.05 && point.x >= 18.55 && point.x <= 28.85;
    return point.y >= 19.35 && point.y <= 33.25 && point.x >= 7.95 && point.x <= 16.50;
}

void KXH_GasPlume(object area, float x, float y)
{
    ApplyEffectAtLocation(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_FNF_GAS_EXPLOSION_ACID),
                          Location(area, Vector(x, y, 0.25), 0.0));
}

void KXH_GasRound(object door, int cycle, int remaining)
{
    if (!GetIsObjectValid(door) || cycle != GetLocalInt(door, "kxh_gas_cycle")) return;
    SetLocalInt(door, "kxh_gas_lingering", remaining);
    if (!remaining) return;

    object area = GetArea(door);
    int rear = GetLocalInt(door, "kxh_inside") < 0;
    if (rear)
    {
        KXH_GasPlume(area, 21.0, 51.5);
        KXH_GasPlume(area, 22.5, 57.0);
        float y;
        for (y = 63.0; y <= 81.0; y += 6.0) KXH_GasPlume(area, 23.0, y);
    }
    else
    {
        KXH_GasPlume(area, 9.75, 21.4);
        KXH_GasPlume(area, 12.3, 26.1);
        KXH_GasPlume(area, 14.7, 30.8);
    }

    int dose = d4(50);
    object target = GetFirstObjectInArea(area, OBJECT_TYPE_CREATURE);
    while (GetIsObjectValid(target))
    {
        object next = GetNextObjectInArea(area, OBJECT_TYPE_CREATURE);
        if (!GetIsDead(target) && !GetIsDM(target) && KXH_InStudyGas(GetPosition(target), rear))
            ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectDamage(dose, DAMAGE_TYPE_ACID), target);
        target = next;
    }
    DelayCommand(RoundsToSeconds(1), KXH_GasRound(door, cycle, remaining - 1));
}

void KXH_StartStudyGas(object door)
{
    if (!KXH_StudyGasActive(door) || GetLocalInt(door, "kxh_gas_lingering")) return;
    int cycle = GetLocalInt(door, "kxh_gas_cycle") + 1;
    SetLocalInt(door, "kxh_gas_cycle", cycle);
    KXH_GasRound(door, cycle, 20);
}

void KXH_ArmStudyDoor(object door)
{
    DeleteLocalInt(door, "kxh_study_rearm");
    SetLocked(door, TRUE);
    SetLockUnlockDC(door, 75);
    if (GetLocalInt(door, "kxh_inside") < 0) return;
    // A successful Disable Trap check removes the native trap from the door.
    if (!GetIsTrapped(door))
    {
        CreateTrapOnObject(TRAP_BASE_TYPE_DEADLY_GAS, door, STANDARD_FACTION_HOSTILE,
                           "kxh_gas_disarm", "kxh_gas_trigger");
    }
    SetTrapOneShot(door, FALSE);
    SetTrapDisarmable(door, TRUE);
    SetTrapDetectDC(door, 23);
    SetTrapDisarmDC(door, 70);
    SetTrapDetectable(door, TRUE);
    SetTrapActive(door, TRUE);
}

void KXH_ResetStudyDoor(string tag)
{
    object door = GetObjectByTag(tag);
    if (!GetIsObjectValid(door)) return;
    KXH_ClearStudyGas(door);
    KXH_SetStudyFloorTraps(GetLocalInt(door, "kxh_inside") < 0, TRUE);
    // Rearm an open door after the engine has closed it.
    if (GetIsOpen(door)) SetLocalInt(door, "kxh_study_rearm", TRUE);
    else KXH_ArmStudyDoor(door);
}

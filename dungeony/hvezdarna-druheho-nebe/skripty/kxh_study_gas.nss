int KXH_StudyGasActive(object door)
{
    return GetIsTrapped(door) && GetTrapActive(door);
}

void KXH_StopStudyGas(object door)
{
    SetTrapDetectable(door, FALSE);
    SetTrapActive(door, FALSE);
    object pc = GetFirstPC();
    while (GetIsObjectValid(pc))
    {
        SetTrapDetectedBy(door, pc, FALSE);
        pc = GetNextPC();
    }
}

void KXH_ArmStudyDoor(object door)
{
    DeleteLocalInt(door, "kxh_study_rearm");
    SetLocked(door, TRUE);
    // A successful Disable Trap check removes the native trap from the door.
    if (!GetIsTrapped(door))
    {
        CreateTrapOnObject(TRAP_BASE_TYPE_DEADLY_GAS, door);
        SetTrapOneShot(door, FALSE);
        SetTrapDisarmable(door, TRUE);
        SetTrapDetectDC(door, 23);
        SetTrapDisarmDC(door, 18);
    }
    SetTrapDetectable(door, TRUE);
    SetTrapActive(door, TRUE);
}

void KXH_ResetStudyDoor()
{
    object door = GetObjectByTag("kxh_study_door");
    if (!GetIsObjectValid(door)) return;
    // Rearm an open door after the engine has closed it.
    if (GetIsOpen(door)) SetLocalInt(door, "kxh_study_rearm", TRUE);
    else KXH_ArmStudyDoor(door);
}

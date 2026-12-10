int KXH_HallDay()
{
    return (GetCalendarYear() * 12 + GetCalendarMonth()) * 28 + GetCalendarDay();
}

int KXH_HallSecond()
{
    return GetTimeHour() * 3600 + GetTimeMinute() * 60 + GetTimeSecond();
}

int KXH_HallRemaining(int branch)
{
    string suffix = IntToString(branch);
    object module = HVD_Module();
    int days = GetLocalInt(module, "kxh_hall_day" + suffix) - KXH_HallDay();
    if (days < 0 || days > 1) return 0;
    int seconds = days * 86400 + GetLocalInt(module, "kxh_hall_end" + suffix) - KXH_HallSecond();
    return seconds > 0 ? seconds : 0;
}

void KXH_SyncHall()
{
    object module = HVD_Module();
    int stairs = KXH_HallRemaining(1) > 0;
    int filter = KXH_HallRemaining(2) > 0;
    int archive = KXH_HallRemaining(3) > 0;
    int state = 8 + stairs + filter * 2 + archive * 4;
    if (GetLocalInt(module, "kxh_hall_display") == state) return;

    int index = 1;
    string anchor = "hvd_hall_eye1";
    object eye = GetWaypointByTag(anchor);
    while (GetIsObjectValid(eye))
    {
        int off = KXH_HallRemaining(GetLocalInt(eye, "branch")) > 0;
        HVD_PlacePart("hvd_hall_light" + IntToString(index),
            off ? "hvd_ray_cut" : "hvd_ray_ready", anchor, 0.0);
        anchor = "hvd_hall_eye" + IntToString(++index);
        eye = GetWaypointByTag(anchor);
    }
    for (index = 1; index <= 3; ++index)
    {
        string suffix = IntToString(index);
        int isolated = KXH_HallRemaining(index) > 0;
        if (isolated) HVD_PlacePart("hvd_led" + suffix, "hvd_panel_lit", "hvd_hall_led" + suffix, 0.0);
        else HVD_Extinguish("hvd_led" + suffix);
        HVD_PlacePart("kxh_lever_arm" + suffix,
            isolated ? "kxh_lever_down" : "kxh_lever_up", "kxh_lever_home" + suffix, 0.0);
    }
    SetLocalInt(module, "kxh_hall_display", state);
}

void KXH_ClearHallBranch(object module, string suffix)
{
    DeleteLocalInt(module, "kxh_hall_day" + suffix);
    DeleteLocalInt(module, "kxh_hall_end" + suffix);
}

void KXH_HallReset()
{
    object module = HVD_Module();
    int branch;
    for (branch = 1; branch <= 3; ++branch)
        KXH_ClearHallBranch(module, IntToString(branch));
    DeleteLocalInt(module, "kxh_hall_display");
    KXH_SyncHall();
}

void HVD_HallSwitch(int branch)
{
    if (branch < 1 || branch > 3) return;
    object module = HVD_Module();
    string suffix = IntToString(branch);
    if (KXH_HallRemaining(branch)) KXH_ClearHallBranch(module, suffix);
    else
    {
        int until = KXH_HallSecond() + 3600;
        SetLocalInt(module, "kxh_hall_day" + suffix, KXH_HallDay() + until / 86400);
        SetLocalInt(module, "kxh_hall_end" + suffix, until % 86400);
    }
    KXH_SyncHall();
    PlaySound("as_sw_lever1");
}

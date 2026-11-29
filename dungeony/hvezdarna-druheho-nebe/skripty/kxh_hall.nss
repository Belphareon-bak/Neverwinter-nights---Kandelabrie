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

string KXH_HallBranchName(int branch)
{
    if (branch == 1) return "Paprsková chodba";
    if (branch == 2) return "Stará filtrovna";
    return "Archiv";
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
    if (stairs || filter || archive)
        HVD_PlacePart("hvd_hall_sink", "hvd_sinkglow", "hvd_hall_sink_home", 0.0);
    else HVD_Extinguish("hvd_hall_sink");
    SetLocalInt(module, "kxh_hall_display", state);
}

void KXH_HallReset()
{
    object module = HVD_Module();
    int branch;
    for (branch = 1; branch <= 3; ++branch)
    {
        string index = IntToString(branch);
        DeleteLocalInt(module, "kxh_hall_day" + index);
        DeleteLocalInt(module, "kxh_hall_end" + index);
    }
    DeleteLocalInt(module, "kxh_hall_display");
    KXH_SyncHall();
}

void KXH_HallStatus(object player)
{
    KXH_SyncHall();
    int branch;
    for (branch = 1; branch <= 3; ++branch)
    {
        int seconds = KXH_HallRemaining(branch);
        string status = seconds > 0
            ? "odstávka, zbývá " + IntToString((seconds + 59) / 60) + " herních min."
            : "v provozu.";
        SendMessageToPC(player, KXH_HallBranchName(branch) + " · " + status);
    }
}

void HVD_HallSwitch(object player, int branch)
{
    if (branch < 1 || branch > 3) return;
    int remaining = KXH_HallRemaining(branch);
    if (remaining)
    {
        SendMessageToPC(player, "Páka drží v odstávce. Zbývá " +
            IntToString((remaining + 59) / 60) + " herních min.");
        return;
    }
    object module = HVD_Module();
    string suffix = IntToString(branch);
    int until = KXH_HallSecond() + 3600;
    SetLocalInt(module, "kxh_hall_day" + suffix, KXH_HallDay() + until / 86400);
    SetLocalInt(module, "kxh_hall_end" + suffix, until % 86400);
    KXH_SyncHall();
    PlaySound("as_sw_lever1");
    HVD_AreaMessage(GetArea(player), KXH_HallBranchName(branch) +
        " · závěr se sklopil na jednu herní hodinu.");
}

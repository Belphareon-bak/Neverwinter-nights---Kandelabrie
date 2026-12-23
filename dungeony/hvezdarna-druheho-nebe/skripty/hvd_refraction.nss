const int HVD_REPAIR_OPTICS = 14;
const int HVD_REPAIR_LAYOUTS = 5;
const int HVD_REPAIR_RELAYS = 4;
const int HVD_RELAY_WHITE = 10;
const int HVD_RELAY_RED = 11;
const int HVD_RELAY_BLUE = 12;
const int HVD_RELAY_GREEN = 13;
const int HVD_RELAY_OUTPUT = 14;

void HVD_RepairJournal(object player)
{
    object module = HVD_Module();
    if (GetLocalInt(module, "hvd_won"))
        AddJournalQuestEntry("hvd_clona_quest", 30, player, FALSE);
    else if (GetLocalInt(module, "hvd_repair_done"))
        AddJournalQuestEntry("hvd_clona_quest", 20, player, FALSE);
    else if (HVD_GuardState() == HVD_GUARD_REPAIR)
        AddJournalQuestEntry("hvd_clona_quest", 10, player, FALSE);
    else
        RemoveJournalQuestEntry("hvd_clona_quest", player, FALSE);
}

void HVD_RepairJournals()
{
    object player = GetFirstPC();
    while (GetIsObjectValid(player))
    {
        if (!GetIsDM(player)) HVD_RepairJournal(player);
        player = GetNextPC();
    }
}

int HVD_RepairMark(int index)
{
    return GetLocalInt(HVD_Module(), "hvd_rep_mark" + IntToString(index));
}

int HVD_RepairVariant()
{
    int variant = GetLocalInt(HVD_Module(), "hvd_repair_variant");
    return variant >= 1 && variant <= HVD_REPAIR_LAYOUTS ? variant : 1;
}

string HVD_RepairMountTag(int index)
{
    return "hvd_rep_m" + IntToString(HVD_RepairVariant()) + IntToString(index);
}

void HVD_FitRepairMirrors()
{
    object module = HVD_Module();
    int variant = HVD_RepairVariant();
    if (GetLocalInt(module, "hvd_repair_fitted") == variant) return;

    int index;
    for (index = 1; index <= HVD_REPAIR_OPTICS; ++index)
    {
        string slot = IntToString(index);
        string tag = "hvd_rep_ctl" + slot;
        string anchor = HVD_RepairMountTag(index);
        object mount = GetWaypointByTag(anchor);
        HVD_PlacePart("hvd_repair_stand" + slot, "hvd_sunstand", anchor, GetLocalFloat(mount, "use_facing"));
        vector approach = Vector(GetLocalFloat(mount, "use_x"), GetLocalFloat(mount, "use_y"), GetPosition(mount).z);
        location spot = Location(GetArea(mount), approach, GetLocalFloat(mount, "use_facing"));
        object previous = GetObjectByTag(tag);
        object control = CreateObject(OBJECT_TYPE_PLACEABLE, "hvd_rep_use", spot);
        if (!GetIsObjectValid(control)) return;
        if (GetIsObjectValid(previous)) DestroyObject(previous);
        SetTag(control, tag);
        SetName(control, GetLocalString(mount, "label"));
        SetLocalString(control, "action", "repair_turn");
        SetLocalInt(control, "mirror", index);
    }

    for (index = 1; index <= HVD_REPAIR_RELAYS; ++index)
    {
        string part = "hvd_repair_relay" + IntToString(index);
        string anchor = "hvd_rr" + IntToString(variant) + IntToString(index);
        if (GetIsObjectValid(GetWaypointByTag(anchor))) HVD_PlacePart(part, "hvd_fixedoptic", anchor, 0.0);
        else HVD_Extinguish(part);
    }
    string stops = "hvd_rs" + IntToString(variant);
    for (index = 1; GetIsObjectValid(GetWaypointByTag(stops + IntToString(index))); ++index)
        HVD_PlacePart("hvd_repair_stop" + IntToString(index), "hvd_teststop", stops + IntToString(index), 0.0);
    int count = index - 1;
    for (; index <= GetLocalInt(module, "hvd_repair_stop_count"); ++index)
        HVD_Extinguish("hvd_repair_stop" + IntToString(index));
    SetLocalInt(module, "hvd_repair_stop_count", count);
    SetLocalInt(module, "hvd_repair_fitted", variant);
}

int HVD_RepairMode(int index)
{
    object mount = GetWaypointByTag(HVD_RepairMountTag(index));
    return GetLocalInt(mount, "mode" + IntToString(HVD_RepairMark(index)));
}

string HVD_RepairKeyTag()
{
    return HVD_ITHREN_KEY + "_" + IntToString(HVD_Run());
}

void HVD_RepairDoorView(object door)
{
    int open = GetIsOpen(door);
    if (!open)
    {
        object area = GetArea(door);
        object player = GetFirstPC();
        while (GetIsObjectValid(player))
        {
            vector point = GetPosition(player);
            if (HVD_PlayerIn(player, area) && point.x >= 41.0 && point.x < GetPosition(door).x &&
                point.y >= 25.6 && point.y <= 34.4)
            {
                open = TRUE;
                break;
            }
            player = GetNextPC();
        }
    }
    int index;
    object marker = GetWaypointByTag("hvd_repair_tile");
    while (GetIsObjectValid(marker))
    {
        int tile = GetLocalInt(marker, open ? "tile_open" : "tile_closed");
        location center = GetLocation(marker);
        if (GetTileID(center) != tile) SetTile(center, tile, 0);
        marker = GetObjectByTag("hvd_repair_tile", ++index);
    }
}

void HVD_ResetRepairDoor()
{
    object door = GetObjectByTag("hvd_repairdoor");
    if (GetIsOpen(door)) AssignCommand(door, ActionCloseDoor(door));
    SetLockKeyTag(door, HVD_RepairKeyTag());
    SetLocked(door, TRUE);
    HVD_RepairDoorView(door);
}

void HVD_RepairDoorHint(object player)
{
    if (!GetLocked(GetObjectByTag("hvd_repairdoor")))
        SendMessageToPC(player, "Zámek servisních dveří je odemčený.");
    else if (HVD_GuardState() == HVD_GUARD_REPAIR)
        SendMessageToPC(player, "Servis otevře držitel Ithrenova klíče. Pro náhradu požádej Ithrena v Ithrenově chrámu.");
    else
        SendMessageToPC(player, "Kamenné dveře jsou zamčené. Klíč svěřuje Ithren po čestné zkoušce.");
}

void HVD_RepairOutletHint(object player)
{
    object module = HVD_Module();
    if (GetLocalInt(module, "hvd_repair_done"))
        SendMessageToPC(player, "Světlovod vede purpurovou až k Poslední lucerně. Ohlas opravu Ithrenovi.");
    else if (GetResRef(GetLocalObject(module, "hvd_output_iris")) == "hvd_iris_open")
        SendMessageToPC(player, "Clona je otevřená. Světlovod čeká na purpurový paprsek.");
    else
        SendMessageToPC(player, "Clona je zavřená. Zelené světlo veď na čidlo clony.");
}

void HVD_RepairBoard(int received)
{
    HVD_Extinguish("hvd_board_line"); // Remove the obsolete indicator in loaded saves.
    if (received)
    {
        HVD_PlacePart("hvd_board_ready", "hvd_board_green", "hvd_outlet_panel", 0.0);
        HVD_PlacePart("hvd_board_received", "hvd_board_purp", "hvd_outlet_panel", 0.0);
    }
    else
    {
        HVD_Extinguish("hvd_board_ready");
        HVD_Extinguish("hvd_board_received");
    }
}

void HVD_RepairSignals()
{
    int index;
    for (index = 1; index <= 2; ++index)
    {
        string tag = "hvd_ward" + IntToString(index);
        if (GetLocalInt(HVD_Module(), "hvd_repair_done"))
            HVD_PlacePart(tag, "hvd_wardglow", tag, 0.0);
        else
            HVD_Extinguish(tag);
    }
}

void HVD_RepairRay(int index, int live, int color = 0, int sealed = FALSE, int mark = -1)
{
    string part = "hvd_repair_ray" + IntToString(index);
    if (!live)
    {
        HVD_Extinguish(part);
        return;
    }
    string anchor = HVD_RepairMountTag(index);
    if (mark < 0) mark = HVD_RepairMark(index);
    string resource = GetLocalString(GetWaypointByTag(anchor), "beam" + IntToString(mark));
    if (sealed) resource = "hvd_rq" + IntToString(color);
    else if (color) resource += IntToString(color);
    HVD_PlacePart(part, resource, anchor, 0.0);
}

int HVD_RepairRelay(int index, int live, int original, int color = 0, int closed = FALSE)
{
    object mount = GetWaypointByTag(HVD_RepairMountTag(index));
    int mark = original ? GetLocalInt(mount, "forward") : HVD_RepairMark(index);
    int mode = GetLocalInt(mount, "mode" + IntToString(mark));
    HVD_RepairRay(index, live, color, closed && mode == 1, mark);
    return live ? mode : 0;
}

void HVD_StopRepairBells(int run)
{
    if (HVD_Run() != run) return;
    SoundObjectStop(GetObjectByTag("hvd_sfx_outbell"));
    SoundObjectStop(GetObjectByTag("hvd_sfx_topbell"));
}

void HVD_RingRepairBells(int run)
{
    if (HVD_Run() != run || !GetLocalInt(HVD_Module(), "hvd_repair_done")) return;
    SoundObjectPlay(GetObjectByTag("hvd_sfx_outbell"));
    SoundObjectPlay(GetObjectByTag("hvd_sfx_topbell"));
    DelayCommand(2.6, HVD_StopRepairBells(run));
}

int HVD_TraceRepair(object player = OBJECT_INVALID, int collapsed = TRUE)
{
    HVD_FitRepairMirrors();
    int live = HVD_GuardState() == HVD_GUARD_REPAIR;
    int index;
    for (index = 1; index <= HVD_REPAIR_OPTICS; ++index)
    {
        string slot = IntToString(index);
        string tag = HVD_RepairMountTag(index);
        float angle = GetLocalFloat(GetWaypointByTag(tag), "angle" + IntToString(HVD_RepairMark(index)));
        HVD_PlacePart("hvd_repair_head" + slot, "hvd_rm" + slot, tag, angle);
    }
    int original = !collapsed && HVD_RepairVariant() == 1;
    int direct = live && original && HVD_RepairMode(1) == 2;
    if (direct) HVD_PlacePart("hvd_repair_ray1", "hvd_old_feed", HVD_RepairMountTag(1), 0.0);
    else HVD_RepairRay(1, live);
    int detour = live && HVD_RepairMode(1) == 1;
    int reachesZ2 = HVD_RepairRelay(HVD_RELAY_WHITE, detour, original) == 1;
    HVD_RepairRay(2, reachesZ2);
    int fed = direct || (reachesZ2 && HVD_RepairMode(2) == 1);
    HVD_RepairRay(3, fed);
    HVD_OpticHum("hvd_sfx_prism", fed);

    int prism = fed ? HVD_RepairMode(3) : 0;
    int spectrum = prism == 1;
    HVD_RepairRay(4, spectrum);
    HVD_RepairRay(5, spectrum);
    int blue = (spectrum || prism == 4) ? HVD_RepairMode(6) : 0;
    int oldBlue = blue == 2 && original;
    if (oldBlue) HVD_PlacePart("hvd_repair_ray6", "hvd_old_blue", HVD_RepairMountTag(6), 0.0);
    else HVD_RepairRay(6, spectrum || prism == 4);
    int green = spectrum ? HVD_RepairMode(5) : 0;
    int redRelay = HVD_RepairRelay(HVD_RELAY_RED, spectrum && HVD_RepairMode(4) == 1, original);
    int blueRelay = HVD_RepairRelay(HVD_RELAY_BLUE, blue == 1, original);
    int greenRelay = HVD_RepairRelay(HVD_RELAY_GREEN, green == 1, original);
    int color = 0;
    if (redRelay == 1) color += 1;
    if (green == 2 || greenRelay == 2) color += 2;
    if (blueRelay == 1 || oldBlue) color += 4;
    HVD_RepairRay(7, color > 0, color);
    HVD_RepairRay(8, greenRelay == 1);

    int opened = greenRelay == 1 && HVD_RepairMode(8) == 1;
    int output = color > 0 && HVD_RepairMode(7) == 1;
    HVD_RepairRay(9, output, color);
    int toRelay = output && HVD_RepairMode(9) == 1;
    int atOutlet = HVD_RepairRelay(HVD_RELAY_OUTPUT, toRelay, original, color, !opened) == 1;
    int received = atOutlet && opened && color == 5;
    HVD_PlacePart("hvd_output_iris", opened ? "hvd_iris_open" : "hvd_iris_closed", "hvd_sun_iris", 0.0);
    HVD_RepairBoard(received);

    object module = HVD_Module();
    if (received && collapsed && !GetLocalInt(module, "hvd_repair_done"))
    {
        SetLocalInt(module, "hvd_repair_done", TRUE);
        HVD_QuietExpedition();
        HVD_RepairJournals();
        HVD_UpdateLastLight();
        HVD_RepairSignals();
        // Let the click of the mirror's latch precede the completion tone.
        int run = HVD_Run();
        DelayCommand(0.55, HVD_RingRepairBells(run));
        if (GetIsObjectValid(player))
            HVD_AreaMessage(GetArea(player),
                "Purpurový paprsek vstoupil do světlovodu. Vítr utichl a hlídky se rozešly. Ohlaste opravu Ithrenovi.");
    }
    else if (atOutlet && GetIsObjectValid(player) && !GetLocalInt(module, "hvd_repair_done"))
    {
        if (opened) SendMessageToPC(player, "Tato kombinace světla není správná. Lucerna potřebuje purpurovou.");
        else HVD_RepairOutletHint(player);
    }
    return received;
}

void HVD_ResetRepair()
{
    object module = HVD_Module();
    if (!GetLocalInt(module, "hvd_repair_variant"))
    {
        int previous = GetCampaignInt("hvezdarna_nebe", "last_repair_variant");
        int variant = 1 + previous % HVD_REPAIR_LAYOUTS;
        SetLocalInt(module, "hvd_repair_variant", variant);
        SetCampaignInt("hvezdarna_nebe", "last_repair_variant", variant);
    }
    DeleteLocalInt(module, "hvd_repair_done");
    HVD_StopRepairBells(HVD_Run());
    int index;
    for (index = 1; index <= HVD_REPAIR_OPTICS; ++index)
    {
        string slot = IntToString(index);
        object mount = GetWaypointByTag(HVD_RepairMountTag(index));
        SetLocalInt(module, "hvd_rep_mark" + slot, GetLocalInt(mount, "initial"));
    }
    HVD_ResetRepairDoor();
    HVD_TraceRepair();
    HVD_RepairSignals();
    HVD_RepairJournals();
}

void HVD_TurnRepair(object player, int index)
{
    if (index < 1 || index > HVD_REPAIR_OPTICS) return;
    if (HVD_GuardState() != HVD_GUARD_REPAIR)
    {
        SendMessageToPC(player, "Služební okruh povoluje Ithren. Nejdřív se vydej do Ithrenova chrámu.");
        return;
    }
    object module = HVD_Module();
    if (GetLocalInt(module, "hvd_repair_done"))
    {
        SendMessageToPC(player, "Seřízení drží ochrannou lucernu. Západka zajistila tuto polohu.");
        return;
    }
    string slot = IntToString(index);
    int mark = (HVD_RepairMark(index) + 1) % 3;
    SetLocalInt(module, "hvd_rep_mark" + slot, mark);
    object mount = GetWaypointByTag(HVD_RepairMountTag(index));
    PlaySound("as_sw_lever1");
    SendMessageToPC(player, HVD_RomanMark(mark + 1) + " · " + GetLocalString(mount, "aim" + IntToString(mark)) + ".");
    HVD_TraceRepair(player);
}

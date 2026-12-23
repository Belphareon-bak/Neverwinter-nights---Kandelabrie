const int HVD_REPAIR_OPTICS = 22;
const int HVD_REPAIR_LAYOUTS = 5;
const int HVD_REPAIR_INLET = 1;
const int HVD_REPAIR_OUTLET = 22;
const int HVD_REPAIR_SUN = 23;
const int HVD_REPAIR_STAR = 24;
const int HVD_REPAIR_WEST = 2;
const float HVD_REPAIR_HEIGHT = 2.62;
const float HVD_REPAIR_BEAM_LENGTH = 2.20;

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

string HVD_RepairNodeTag(int node)
{
    if (node > HVD_REPAIR_INLET && node < HVD_REPAIR_OUTLET)
        return HVD_RepairMountTag(node + 1);
    return "hvd_fr" + IntToString(HVD_RepairVariant()) + "n" + IntToString(node);
}

string HVD_RepairSensorName()
{
    return GetLocalInt(GetWaypointByTag(HVD_RepairNodeTag(HVD_REPAIR_INLET)), "sensor") == 2 ? "Slunce" : "Hvězda";
}

vector HVD_RepairAim(object mount, int mark)
{
    string mode = IntToString(mark);
    return Vector(GetLocalFloat(mount, "x" + mode), GetLocalFloat(mount, "y" + mode), GetPosition(mount).z);
}

float HVD_FeedFacing(object mount, int slot)
{
    vector here = GetPosition(mount);
    vector from = slot == 1 ? Vector(44.1, 35.7, here.z) : GetPosition(GetWaypointByTag(HVD_RepairMountTag(1)));
    vector incoming = VectorNormalize(here - from);
    vector outgoing = VectorNormalize(HVD_RepairAim(mount, HVD_RepairMark(slot)) - here);
    vector normal = incoming - outgoing;
    return VectorMagnitude(normal) > 0.01 ? VectorToAngle(normal) : VectorToAngle(incoming) + 90.0;
}

void HVD_ClearOldRepair()
{
    object module = HVD_Module();
    int index;
    for (index = 1; index <= 14; ++index)
    {
        string slot = IntToString(index);
        object lever = GetObjectByTag("hvd_rep_ctl" + slot);
        if (GetResRef(lever) == "hvd_rep_use") DestroyObject(lever);
        HVD_Extinguish("hvd_repair_stand" + slot);
        HVD_Extinguish("hvd_repair_head" + slot);
        HVD_Extinguish("hvd_repair_ray" + slot);
        HVD_Extinguish("hvd_repair_relay" + slot);
    }
    for (index = 1; index <= GetLocalInt(module, "hvd_repair_stop_count"); ++index)
        HVD_Extinguish("hvd_repair_stop" + IntToString(index));
    DeleteLocalInt(module, "hvd_repair_stop_count");
}

void HVD_GridPane(string part, string anchor, int hue, int turn)
{
    if (hue)
        HVD_PlacePart(part, "hvd_gridg" + IntToString(hue), anchor, turn == 0 ? 135.0 : 45.0);
    else
        HVD_Extinguish(part);
}

void HVD_FitRepairMirrors()
{
    object module = HVD_Module();
    int variant = HVD_RepairVariant();
    if (GetLocalInt(module, "hvd_grid_fitted") != variant)
    {
        if (!GetLocalInt(module, "hvd_grid_fitted")) HVD_ClearOldRepair();
        HVD_PlacePart("hvd_fold_sun", "hvd_green_eye", HVD_RepairNodeTag(HVD_REPAIR_SUN), 0.0);
        HVD_PlacePart("hvd_fold_star", "hvd_green_star", HVD_RepairNodeTag(HVD_REPAIR_STAR), 0.0);
        HVD_PlacePart("hvd_grid_floor", "hvd_gridframe", "hvd_grid_origin", 0.0);
        HVD_PlacePart("hvd_grid_iris", "hvd_gridiris", "hvd_sun_iris", 0.0);
        HVD_PlacePart("hvd_grid_feed1", "hvd_gridfixed", "hvd_feed_elbow", 0.0);
        HVD_PlacePart("hvd_grid_feed2", "hvd_gridfixed", HVD_RepairNodeTag(HVD_REPAIR_INLET), 0.0);
        HVD_GridPane("hvd_grid_elbow", "hvd_feed_elbow", 7, 1);
        HVD_GridPane("hvd_grid_inlet", HVD_RepairNodeTag(HVD_REPAIR_INLET), 7, 1);
        SetName(GetObjectByTag("hvd_optic_board"), "Ověřovací tabulka · " + HVD_RepairSensorName());
        SetLocalInt(module, "hvd_grid_fitted", variant);
    }

    int index;
    for (index = 1; index <= HVD_REPAIR_OPTICS; ++index)
    {
        string slot = IntToString(index);
        string anchor = HVD_RepairMountTag(index);
        object mount = GetWaypointByTag(anchor);
        string part = "hvd_fold_control" + slot;
        HVD_PlacePart(part, index <= 2 ? "hvd_sunstand" : "hvd_gridped", anchor, 0.0);
        object control = GetLocalObject(module, part);
        SetTag(control, "hvd_rep_ctl" + slot);
        SetName(control, GetLocalString(mount, "label"));
        SetLocalString(control, "action", "repair_turn");
        SetLocalInt(control, "mirror", index);
        if (index <= 2)
            HVD_PlacePart("hvd_fold_glass" + slot, "hvd_rm" + slot, anchor, HVD_FeedFacing(mount, index));
        else
        {
            int turn = HVD_RepairMark(index);
            HVD_GridPane("hvd_fold_glass" + slot, anchor, GetLocalInt(mount, "slash"), turn);
            HVD_GridPane("hvd_grid_cross" + slot, anchor, GetLocalInt(mount, "back"), 1 - turn);
        }
    }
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
        SendMessageToPC(player, "Clona je zavřená. Čistou zelenou veď na čidlo " + HVD_RepairSensorName() + ".");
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

void HVD_RenderRepairBeam(object area, vector from, vector to, int color, int start)
{
    object module = HVD_Module();
    string key = "hvd_fold_beam" + IntToString(start);
    object old = GetLocalObject(module, key);
    string resource = "hvd_rq" + IntToString(color);
    if (GetIsObjectValid(old) && GetResRef(old) == resource &&
        VectorMagnitude(GetPosition(old) - from) < 0.01 &&
        VectorMagnitude(GetPositionFromLocation(GetLocalLocation(old, "beam_to")) - to) < 0.01) return;

    float facing = VectorToAngle(to - from) - 90.0; // Authored tube points west at facing 90.
    if (facing < 0.0) facing += 360.0;
    object beam = CreateObject(OBJECT_TYPE_PLACEABLE, resource, Location(area, from, facing));
    if (!GetIsObjectValid(beam)) return;
    float scale = VectorMagnitude(to - from) / HVD_REPAIR_BEAM_LENGTH;
    SetObjectVisualTransform(beam, OBJECT_VISUAL_TRANSFORM_SCALE, scale);
    SetObjectVisualTransform(beam, OBJECT_VISUAL_TRANSFORM_TRANSLATE_Z, HVD_REPAIR_HEIGHT * (1.0 - scale));
    SetLocalLocation(beam, "beam_to", Location(area, to, 0.0));
    if (GetIsObjectValid(old)) DestroyObject(old);
    SetLocalObject(module, key, beam);
}

int HVD_AddRepairRay(object area, vector from, vector to, int color, int count)
{
    if (!color) return count;
    float length = VectorMagnitude(to - from);
    if (length < 0.1) return count;
    int pieces = 1 + FloatToInt(length / 3.05);
    vector step = (to - from) / IntToFloat(pieces);
    int piece;
    for (piece = 0; piece < pieces; ++piece)
    {
        vector destination = piece == pieces - 1 ? to : from + step;
        HVD_RenderRepairBeam(area, from, destination, color, ++count);
        from = destination;
    }
    return count;
}

int HVD_TraceRepairColor(int color)
{
    int node = HVD_REPAIR_INLET;
    int direction = HVD_REPAIR_WEST;
    while (node && node < HVD_REPAIR_OUTLET)
    {
        object mount = GetWaypointByTag(HVD_RepairNodeTag(node));
        if (node > HVD_REPAIR_INLET)
        {
            int turn = HVD_RepairMark(node + 1);
            if (GetLocalInt(mount, turn ? "back" : "slash") & color)
                direction = direction ^ 1;
            else if (GetLocalInt(mount, turn ? "slash" : "back") & color)
                direction = 3 - direction;
        }
        string beam = "lit" + IntToString(direction);
        int existing = GetLocalInt(mount, beam);
        if (existing & color) return 0; // An already visited directed segment closes a loop.
        SetLocalInt(mount, beam, existing | color);
        node = GetLocalInt(mount, "next" + IntToString(direction));
        if (node == HVD_REPAIR_INLET) return 0;
    }
    return node == HVD_REPAIR_OUTLET && direction != HVD_REPAIR_WEST ? 0 : node;
}

int HVD_RenderRepairHall(object area, int opened, int count)
{
    int node, direction;
    for (node = HVD_REPAIR_INLET; node < HVD_REPAIR_OUTLET; ++node)
    {
        object mount = GetWaypointByTag(HVD_RepairNodeTag(node));
        for (direction = 0; direction < 4; ++direction)
        {
            string edge = IntToString(direction);
            int color = GetLocalInt(mount, "lit" + edge);
            if (!color) continue;
            int next = GetLocalInt(mount, "next" + edge);
            vector from = GetPosition(mount);
            vector aim = HVD_RepairAim(mount, direction);
            if (!opened && next == HVD_REPAIR_OUTLET)
                aim = GetPosition(GetWaypointByTag("hvd_sun_iris"));
            if (next >= HVD_REPAIR_INLET && next < HVD_REPAIR_OUTLET)
            {
                object opposite = GetWaypointByTag(HVD_RepairNodeTag(next));
                int backward = GetLocalInt(opposite, "lit" + IntToString((direction + 2) % 4));
                if (backward == color && next < node) continue;
                if (backward && backward != color)
                {
                    // Opposite rays pass each other without appearing as one mixed beam.
                    vector shift = VectorNormalize(Vector(aim.y - from.y, from.x - aim.x, 0.0)) * 0.12;
                    from = from + shift;
                    aim = aim + shift;
                }
            }
            count = HVD_AddRepairRay(area, from, aim, color, count);
        }
    }
    return count;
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

int HVD_TraceRepair(object player = OBJECT_INVALID)
{
    object module = HVD_Module();
    HVD_FitRepairMirrors();
    int live = HVD_GuardState() == HVD_GUARD_REPAIR || GetLocalInt(module, "hvd_repair_done");
    object z1 = GetWaypointByTag(HVD_RepairMountTag(1));
    object z2 = GetWaypointByTag(HVD_RepairMountTag(2));
    object area = GetArea(z1);
    int count = 0;
    int first = HVD_RepairMark(1);
    int second = HVD_RepairMark(2);
    int toSlot = live && first == 1;
    int fed = toSlot && second == 1;
    if (live) count = HVD_AddRepairRay(area, GetPosition(z1), HVD_RepairAim(z1, first), 7, count);
    if (toSlot) count = HVD_AddRepairRay(area, GetPosition(z2), HVD_RepairAim(z2, second), 7, count);
    if (fed)
    {
        vector elbow = GetPosition(GetWaypointByTag("hvd_feed_elbow"));
        vector inlet = GetPosition(GetWaypointByTag(HVD_RepairNodeTag(HVD_REPAIR_INLET)));
        count = HVD_AddRepairRay(area, HVD_RepairAim(z2, second), elbow, 7, count);
        count = HVD_AddRepairRay(area, elbow, inlet, 7, count);
    }
    HVD_OpticHum("hvd_sfx_prism", fed);

    int node, direction;
    for (node = HVD_REPAIR_INLET; node < HVD_REPAIR_OUTLET; ++node)
    {
        object mount = GetWaypointByTag(HVD_RepairNodeTag(node));
        for (direction = 0; direction < 4; ++direction)
            DeleteLocalInt(mount, "lit" + IntToString(direction));
    }
    int color = 0;
    int sensor = 0;
    if (fed)
    {
        int active = HVD_REPAIR_OUTLET - 1 +
            GetLocalInt(GetWaypointByTag(HVD_RepairNodeTag(HVD_REPAIR_INLET)), "sensor");
        int hue;
        for (hue = 1; hue <= 4; hue *= 2)
        {
            int destination = HVD_TraceRepairColor(hue);
            if (destination == HVD_REPAIR_OUTLET) color = color | hue;
            else if (destination == active) sensor = sensor | hue;
        }
    }
    int opened = sensor == 2;
    count = HVD_RenderRepairHall(area, opened, count);
    int unused;
    for (unused = count + 1; unused <= GetLocalInt(module, "hvd_fold_beam_count"); ++unused)
        HVD_Extinguish("hvd_fold_beam" + IntToString(unused));
    SetLocalInt(module, "hvd_fold_beam_count", count);

    int received = opened && color == 5;
    HVD_PlacePart("hvd_output_iris", opened ? "hvd_iris_open" : "hvd_iris_closed", "hvd_sun_iris", 0.0);
    HVD_RepairBoard(received);
    if (received && !GetLocalInt(module, "hvd_repair_done"))
    {
        SetLocalInt(module, "hvd_repair_done", TRUE);
        HVD_QuietExpedition();
        HVD_RepairJournals();
        HVD_UpdateLastLight();
        HVD_RepairSignals();
        int run = HVD_Run();
        DelayCommand(0.55, HVD_RingRepairBells(run));
        if (GetIsObjectValid(player))
            HVD_AreaMessage(GetArea(player),
                "Purpurový paprsek vstoupil do světlovodu. Vítr utichl a hlídky se rozešly. Ohlaste opravu Ithrenovi.");
    }
    int status = opened ? color : (color == 5 ? 8 : 0);
    if (status && status != GetLocalInt(module, "hvd_fold_notice") && !received &&
        GetIsObjectValid(player) && !GetLocalInt(module, "hvd_repair_done"))
    {
        if (opened) SendMessageToPC(player, "Tato kombinace světla není správná. Lucerna potřebuje purpurovou.");
        else HVD_RepairOutletHint(player);
    }
    SetLocalInt(module, "hvd_fold_notice", status);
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
    object mount = GetWaypointByTag(HVD_RepairMountTag(index));
    int marks = GetLocalInt(mount, "marks");
    if (marks < 2) return;
    int mark = (HVD_RepairMark(index) + 1) % marks;
    SetLocalInt(module, "hvd_rep_mark" + slot, mark);
    PlaySound("as_sw_lever1");
    HVD_TraceRepair(player);
}

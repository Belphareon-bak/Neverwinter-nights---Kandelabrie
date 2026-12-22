void K1HerbBatch(object manager)
{
    if (!GetIsObjectValid(manager)) return;
    object field = GetArea(manager);
    string template = GetLocalString(manager, "k1h_plant");
    int total = GetLocalInt(manager, "k1h_count");
    if (total < 4 || template == "" || !GetIsObjectValid(field)) return;

    int i;
    for (i = 0; i < total; ++i)
    {
        string suffix = IntToString(i);
        object plant = GetLocalObject(manager, "k1h_live" + suffix);
        if (GetIsObjectValid(plant))
        {
            SetPlotFlag(plant, FALSE);
            DestroyObject(plant);
        }
        DeleteLocalObject(manager, "k1h_live" + suffix);
        SetLocalInt(manager, "k1h_order" + suffix, i);
    }

    for (i = 0; i < 4; ++i)
    {
        string slot = IntToString(i);
        string swap = IntToString(i + Random(total - i));
        int pick = GetLocalInt(manager, "k1h_order" + swap);
        SetLocalInt(manager, "k1h_order" + swap, GetLocalInt(manager, "k1h_order" + slot));
        string pos = IntToString(pick);
        vector point = Vector(GetLocalFloat(manager, "k1h_x" + pos),
                              GetLocalFloat(manager, "k1h_y" + pos),
                              GetLocalFloat(manager, "k1h_z" + pos));
        object plant = CreateObject(OBJECT_TYPE_PLACEABLE, template, Location(field, point, 0.0));
        if (GetIsObjectValid(plant)) SetLocalObject(manager, "k1h_live" + slot, plant);
    }
    DelayCommand(IntToFloat(GetLocalInt(manager, "k1h_reset")), K1HerbBatch(manager));
}

void main()
{
    if (GetLocalInt(OBJECT_SELF, "k1h_started")) return;
    SetLocalInt(OBJECT_SELF, "k1h_started", TRUE);
    K1HerbBatch(OBJECT_SELF);
}

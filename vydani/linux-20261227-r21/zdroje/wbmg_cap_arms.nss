void WBMArmCaptain(object weapon)
{
    if (!GetIsObjectValid(weapon) || GetLocalInt(weapon, "wbmg_cap_onhit")) return;
    SetLocalInt(weapon, "wbmg_cap_onhit", TRUE);
    AddItemProperty(DURATION_TYPE_PERMANENT,
        ItemPropertyOnHitCastSpell(IP_CONST_ONHIT_CASTSPELL_ONHIT_UNIQUEPOWER, 1), weapon);
}

void main()
{
    if (GetResRef(OBJECT_SELF) != "wbmg_maugcap") return;
    WBMArmCaptain(GetItemInSlot(INVENTORY_SLOT_RIGHTHAND));
    WBMArmCaptain(GetItemInSlot(INVENTORY_SLOT_LEFTHAND));
}

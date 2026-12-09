void main()
{
    if (GetLocalInt(GetItemActivated(), "hvd_ioun_kind"))
        ExecuteScript("hvd_ioun_use", OBJECT_SELF);
    else ExecuteScript("_ev_onactivate", OBJECT_SELF);
}

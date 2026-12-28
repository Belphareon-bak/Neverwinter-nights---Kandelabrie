#include "wbd_mechan"
#include "wb8_city_inc"

void main()
{
    object pc=GetEnteringObject();
    if (GetIsPC(pc) && K23Mountain(GetTag(OBJECT_SELF))) K23Arrive();
    if (WBDLiving(pc))
    {
        string area=GetTag(OBJECT_SELF);
        if (area=="wbmi_ves" || area=="wbmi_sin" || area=="wbmi_kovarna" ||
            area=="wbmi_staje" || area=="wbmi_domek" || area=="wbmi_sluj")
            ExecuteScript("wbd_vil_state",OBJECT_SELF);
        if (area=="wbmi_sestup") SetObjectVisibleDistance(WBDTag("wbr_shell_s"),175.0);
        if (area=="wbmi_mesto") WBCityArrive(pc, OBJECT_SELF);
        if (GetTag(OBJECT_SELF)=="wbmy_pukl2" && !GetLocalInt(OBJECT_SELF,"wbd_pulse") &&
            !GetLocalInt(GetModule(),"wbd_u"))
        {
            SetLocalInt(OBJECT_SELF,"wbd_pulse",1);
            DelayCommand(0.45,WBDPulseWarning(OBJECT_SELF));
        }
    }
    ExecuteScript("_ev_area_enter",OBJECT_SELF);
}

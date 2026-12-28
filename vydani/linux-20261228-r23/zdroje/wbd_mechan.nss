#include "wbd_core"
#include "k23_visit_i"

void WBDResetMithril()
{
    object mod=GetModule();
    if (GetIsObjectValid(WBDTag("wb8_depot")))
    {
        ExecuteScript("wb8_reset",mod);
        return;
    }
    SetLocalInt(mod,"wbd_mi",0);
    SetLocalInt(mod,"wbr_water",0);
    DeleteLocalInt(mod,"wbr_flushing");
    WBDClose(WBDTag("wbd_m4_gate"));
    object inlet=WBDTag("wbr_inlet");
    object screen=WBDTag("wbr_screen");
    object gate=WBDTag("wbr_gate");
    AssignCommand(inlet,PlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE));
    AssignCommand(screen,PlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE));
    AssignCommand(gate,PlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE));
    SoundObjectStop(WBDTag("wbr_flush"));
    ExecuteScript("wbd_rail_wat",mod);
}

void WBDResetMyrkandit()
{
    object mod = GetModule();
    SetLocalInt(mod,"wbd_u",0);
    SetLocalInt(mod,"wbd_r",0);
    WBDLight(WBDTag("wbd_ki_tl"),0);
    WBDGatePair("wbd_b_gate_",FALSE);
    object arm=WBDTag("wbd_ki_r");
    if (GetIsObjectValid(arm)) AssignCommand(arm,PlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE));
    arm=WBDTag("wbd_kiii_u");
    if (GetIsObjectValid(arm)) AssignCommand(arm,PlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE));
}

int WBDFloorOccupied(int myrk)
{
    object pc = GetFirstPC();
    while (GetIsObjectValid(pc))
    {
        string tag=GetTag(GetArea(pc));
        if (myrk && GetStringLeft(tag,5)=="wbmy_") return TRUE;
        if (!myrk && K23Mountain(tag)) return TRUE;
        pc=GetNextPC();
    }
    return FALSE;
}

void WBDWatchReset()
{
    object mod=GetModule();
    if (GetIsObjectValid(WBDTag("wbmi_dul1")))
    {
        if (GetIsObjectValid(WBDTag("wbmg_black4a"))) ExecuteScript("wbmg_tick",mod);
        K23Poll();
    }
    if (GetIsObjectValid(WBDTag("wbmy_pukl1")))
    {
        if (WBDFloorOccupied(TRUE) || GetLocalInt(mod,"wbd_my_cross"))
            SetLocalInt(mod,"wbd_my_empty",0);
        else
        {
            int my=GetLocalInt(mod,"wbd_my_empty")+1;
            if (my==300) WBDResetMyrkandit();
            SetLocalInt(mod,"wbd_my_empty",my);
        }
    }
    DelayCommand(1.0,WBDWatchReset());
}

void WBDPulseWarning(object area);

void WBDShowPulse(object area, float x0,float y0,float x1,float y1)
{
    if (!GetLocalInt(GetModule(),"wbd_u"))
        WBDOutline(area,x0,y0,x1,y1,VFX_IMP_FLAME_M);
}

void WBDQuiet(object sound)
{
    if (GetIsObjectValid(sound)) SoundObjectStop(sound);
}

void WBDPulseStrike(object area)
{
    if (!WBDAreaPC(area) || GetLocalInt(GetModule(),"wbd_u"))
    {
        DeleteLocalInt(area,"wbd_pulse");
        return;
    }
    object band=WBDTag("wbd_band");
    float x0=GetLocalFloat(band,"x0");
    float x1=GetLocalFloat(band,"x1");
    float y0=GetLocalFloat(band,"y0");
    float y1=GetLocalFloat(band,"y1");
    WBDQuiet(WBDTag("wbd_kii_z"));
    WBDOutline(area,x0,y0,x1,y1,VFX_IMP_SONIC);
    object pc=GetFirstPC();
    while (GetIsObjectValid(pc))
    {
        if (WBDLiving(pc) && WBDIn(pc,area,x0,y0,x1,y1))
            WBDDamage(pc,WBDTag("wbd_kii_h"),d6(8),DAMAGE_TYPE_SONIC,34);
        pc=GetNextPC();
    }
    WBDLight(WBDTag("wbd_kii_h"),0);
    WBDLight(WBDTag("wbd_kii_c"),0);
    DelayCommand(4.0,WBDPulseWarning(area));
}

void WBDPulseWarning(object area)
{
    if (!WBDAreaPC(area) || GetLocalInt(GetModule(),"wbd_u"))
    {
        DeleteLocalInt(area,"wbd_pulse");
        return;
    }
    SetLocalInt(area,"wbd_pulse",1);
    object band=WBDTag("wbd_band");
    float x0=GetLocalFloat(band,"x0");
    float x1=GetLocalFloat(band,"x1");
    float y0=GetLocalFloat(band,"y0");
    float y1=GetLocalFloat(band,"y1");
    WBDLight(WBDTag("wbd_kii_h"),VFX_DUR_AURA_RED_LIGHT);
    WBDLight(WBDTag("wbd_kii_c"),VFX_DUR_AURA_RED_LIGHT);
    SoundObjectPlay(WBDTag("wbd_kii_z"));
    WBDShowPulse(area,x0,y0,x1,y1);
    DelayCommand(1.0,WBDShowPulse(area,x0,y0,x1,y1));
    DelayCommand(2.0,WBDShowPulse(area,x0,y0,x1,y1));
    DelayCommand(3.0,WBDPulseStrike(area));
}

void WBDPlateSafeClose(int serial)
{
    object mod=GetModule();
    if (GetLocalInt(mod,"wbd_k1_serial")!=serial || GetLocalInt(mod,"wbd_k1_ready")) return;
    object gate=WBDTag("fen_dohlubiny_out2");
    object pc=GetFirstPC();
    while (GetIsObjectValid(pc))
    {
        if ((GetArea(pc)==GetArea(gate) && GetDistanceBetween(pc,gate)<1.55)
            || GetLocalInt(mod,"wbd_my_cross"))
        {
            DelayCommand(1.0,WBDPlateSafeClose(serial));
            return;
        }
        pc=GetNextPC();
    }
    WBDClose(gate);
}

void WBDPlateExpire(int serial)
{
    object mod=GetModule();
    if (GetLocalInt(mod,"wbd_k1_serial") != serial) return;
    DeleteLocalObject(mod,"wbd_k1_a");
    DeleteLocalObject(mod,"wbd_k1_b");
    DeleteLocalInt(mod,"wbd_k1_ready");
    WBDPlateSafeClose(serial);
}

void WBDPlateScan(object zone)
{
    object mod=GetModule();
    object area=GetArea(zone);
    object s1=WBDTag("wbd_s1");
    object s2=WBDTag("wbd_s2");
    object first=OBJECT_INVALID;
    object second=OBJECT_INVALID;
    int solo=WBDK1Solo();
    int people=FALSE;
    object pc=GetFirstPC();
    while (GetIsObjectValid(pc))
    {
        if (WBDLiving(pc) && WBDIn(pc,area,67.,99.,83.,111.))
        {
            people=TRUE;
            if (GetDistanceBetween(pc,s1)<=1.1) first=pc;
        }
        pc=GetNextPC();
    }
    pc=GetFirstPC();
    object east=OBJECT_INVALID;
    while (GetIsObjectValid(pc))
    {
        if (WBDLiving(pc) && GetArea(pc)==area && GetDistanceBetween(pc,s2)<=1.1)
        {
            east=pc;
            if (!solo && GetIsObjectValid(first) && pc!=first && GetFactionEqual(pc,first))
                second=pc;
        }
        pc=GetNextPC();
    }
    int s2On=GetIsObjectValid(east);
    if (GetIsObjectValid(first) != GetLocalInt(zone,"wbd_s1_on"))
    {
        SetLocalInt(zone,"wbd_s1_on",GetIsObjectValid(first));
        WBDLight(WBDTag("wbd_plate_1"),GetIsObjectValid(first) ? VFX_DUR_AURA_GREEN : 0);
    }
    if (s2On != GetLocalInt(zone,"wbd_s2_on"))
    {
        SetLocalInt(zone,"wbd_s2_on",s2On);
        WBDLight(WBDTag("wbd_plate_2"),s2On ? VFX_DUR_AURA_GREEN : 0);
    }
    int plate=GetIsObjectValid(first) ? 1 : 0;
    if (solo && !plate && s2On)
    {
        first=east;
        plate=2;
    }
    int beats=GetLocalInt(zone,"wbd_ticks");
    if (first!=GetLocalObject(zone,"wbd_first") || second!=GetLocalObject(zone,"wbd_second") ||
        (solo && plate!=GetLocalInt(zone,"wbd_k1_plate")))
        beats=0;
    SetLocalObject(zone,"wbd_first",first);
    SetLocalObject(zone,"wbd_second",second);
    if (solo) SetLocalInt(zone,"wbd_k1_plate",plate);
    if (GetIsObjectValid(first) && (solo || GetIsObjectValid(second)) && !GetLocalInt(mod,"wbd_k1_ready"))
    {
        if (beats==12)
        {
            int serial=GetLocalInt(mod,"wbd_k1_serial")+1;
            SetLocalInt(mod,"wbd_k1_serial",serial);
            SetLocalInt(mod,"wbd_k1_ready",TRUE);
            SetLocalObject(mod,"wbd_k1_a",first);
            SetLocalObject(mod,"wbd_k1_b",second);
            WBDOpen(WBDTag("fen_dohlubiny_out2"));
            if (solo)
                WBDTell(first,"Brána K1 se zvedla. Máš 60 vteøin na prùchod.");
            else
            {
                WBDTell(first,"Brána K1 se zvedla. Máte 60 vteøin na prùchod.");
                WBDTell(second,"Brána K1 se zvedla. Máte 60 vteøin na prùchod.");
            }
            AssignCommand(mod,DelayCommand(60.0,WBDPlateExpire(serial)));
        }
        ++beats;
    }
    else beats=0;
    SetLocalInt(zone,"wbd_ticks",beats);
    SetLocalInt(zone,"wbd_scan",people);
    if (people) DelayCommand(0.25,WBDPlateScan(zone));
}

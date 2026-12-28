#include "er_core"

string WB8Lane(int level)
{
    int arm=level==6 ? GetLocalInt(GetModule(),"wb8_branch") : 0;
    return "h"+IntToString(level)+IntToString(arm);
}

object WB8ParkedCart(int slot,string lane)
{
    int home;
    for (home=5;home<=7;home++)
    {
        object state=WBRCartHome(home);
        if (GetIsObjectValid(GetLocalObject(state,"wbr_cart")) && !GetLocalInt(state,"wbr_docked") &&
            GetLocalInt(state,"wbr_cart_level")==slot && GetLocalString(state,"wbr_cart_lane")==lane)
            return state;
    }
    return OBJECT_INVALID;
}

void WB8RestoreCarts()
{
    object mod=GetModule();
    object legacy=GetLocalObject(mod,"wbr_cart");
    if (GetIsObjectValid(legacy))
    {
        int slot=GetLocalInt(mod,"wbr_cart_level");
        int home=slot>=5 && slot<=7 ? slot : 7;
        // Pøedchozí vývoz mohl zanechat jediný vozík i s nákladem venku.
        if (slot==8 && !WBRPark(WBRCartHome(2),2,FALSE,"h20"))
        {
            WriteTimestampedLogEntry("Bílá Žíla: Pùvodní venkovní náklad se nepodaøilo pøemístit.");
            return;
        }
        object state=WBRCartHome(home);
        object cart=GetLocalObject(mod,"wbr_cart");
        SetLocalObject(state,"wbr_cart",cart);
        SetLocalObject(cart,"wbr_state",state);
        SetLocalObject(state,"wbr_pile",GetLocalObject(mod,"wbr_pile"));
        SetLocalInt(state,"wbr_cart_level",GetLocalInt(mod,"wbr_cart_level"));
        SetLocalInt(state,"wbr_docked",GetLocalInt(mod,"wbr_docked"));
        SetLocalString(state,"wbr_cart_lane",GetLocalString(mod,"wbr_cart_lane"));
        DeleteLocalObject(mod,"wbr_cart");
        DeleteLocalObject(mod,"wbr_pile");
        DeleteLocalInt(mod,"wbr_cart_level");
        DeleteLocalInt(mod,"wbr_docked");
        DeleteLocalString(mod,"wbr_cart_lane");
    }
    int slot;
    for (slot=5;slot<=7;slot++)
    {
        object state=WBRCartHome(slot);
        string label="Dùlní vozík "+IntToString(slot-4);
        SetLocalString(state,"wbr_cart_name",label);
        object cart=GetLocalObject(state,"wbr_cart");
        if (GetIsObjectValid(cart))
        {
            object parking=WBRParkingPoint(state);
            WBRMoveCart(parking,0.0,0.0,state);
            SetName(cart,label);
            WBRAccess(cart,TRUE);
            WBRShowCargo(parking,state);
        }
        else WBRPark(state,slot,FALSE,"h"+IntToString(slot)+"0",state);
    }
    ERParkCartAtStop(ERGet("current",0));
}

int WB8Busy(string key)
{
    object mod=GetModule();
    return GetLocalInt(mod,"wb8_busy"+key) || (key=="a" && GetLocalInt(mod,"wbr_busy"));
}

void WB8Animate(object part,int active)
{
    if (GetIsObjectValid(part))
        AssignCommand(part,PlayAnimation(active ? ANIMATION_PLACEABLE_ACTIVATE : ANIMATION_PLACEABLE_DEACTIVATE));
}

void WB8Wheels(int running)
{
    if (running)
    {
        SoundObjectPlay(WBDTag("wb8_noisea"));
        SoundObjectPlay(WBDTag("wb8_noiseb"));
    }
    else
    {
        SoundObjectStop(WBDTag("wb8_noisea"));
        SoundObjectStop(WBDTag("wb8_noiseb"));
    }
    WBRSpin("wb8_wheela",running,360.);
    WBRSpin("wb8_wheelb",running,-360.);
}

void WB8WaterSegment(string key,int step,int running)
{
    object mod=GetModule();
    string tag="wb8_water"+key+IntToString(step);
    object segment=GetLocalObject(mod,tag);
    if (running && !GetIsObjectValid(segment))
    {
        object at=WBDTag("wb8_water"+key);
        segment=WBRSpawn("wb8_flow"+key+IntToString(step),at);
        SetLocalObject(mod,tag,segment);
    }
    else if (!running)
    {
        if (GetIsObjectValid(segment)) DestroyObject(segment);
        DeleteLocalObject(mod,tag);
    }
}

void WB8Fill(int step,int generation)
{
    object mod=GetModule();
    if (generation!=GetLocalInt(mod,"wb8_fill_generation")) return;
    if (step==5)
    {
        DeleteLocalInt(mod,"wb8_filling");
        SetLocalInt(mod,"wb8_source",TRUE);
        WB8Wheels(TRUE);
        return;
    }
    WB8WaterSegment("a",step,TRUE);
    WB8WaterSegment("b",step,TRUE);
    AssignCommand(mod,DelayCommand(.48,WB8Fill(step+1,generation)));
}

void WB8Supply(int running)
{
    object mod=GetModule();
    SetLocalInt(mod,"wb8_source",running);
    SetLocalInt(mod,"wb8_fill_generation",GetLocalInt(mod,"wb8_fill_generation")+1);
    DeleteLocalInt(mod,"wb8_filling");
    WB8Animate(WBDTag("wb8_sluice"),running);
    int step;
    for (step=0;step<5;++step)
    {
        WB8WaterSegment("a",step,running);
        WB8WaterSegment("b",step,running);
    }
    WB8Wheels(running);
}

void WB8Reset()
{
    if (WB8Busy("a") || WB8Busy("b")) return;
    WB8Supply(FALSE);
}

void WB8Init()
{
    object mod=GetModule();
    int fresh=!GetLocalInt(mod,"wb8_initialized");
    if (fresh)
    {
        SetLocalInt(mod,"wb8_levela",2);
        SetLocalInt(mod,"wb8_levelb",2);
        SetLocalInt(mod,"wb8_initialized",TRUE);
    }
    DeleteLocalInt(mod,"wb8_busya");
    DeleteLocalInt(mod,"wb8_busyb");
    DeleteLocalInt(mod,"wbr_busy");
    ERDock(0,7-GetLocalInt(mod,"wb8_levela"));
    ERDock(1,7-GetLocalInt(mod,"wb8_levelb"));
    WB8Supply(!fresh && GetLocalInt(mod,"wb8_source"));
    WB8RestoreCarts();
    int generation=GetLocalInt(mod,"er_generation")+1;
    SetLocalInt(mod,"er_generation",generation);
    AssignCommand(mod,DelayCommand(.30,ERClock(generation)));
}

void WB8Sluice()
{
    object mod=GetModule();
    if (ERPowered(0) || GetLocalInt(mod,"wb8_filling")) return;
    SetLocalInt(mod,"wb8_source",TRUE);
    SetLocalInt(mod,"wb8_filling",TRUE);
    int generation=GetLocalInt(mod,"wb8_fill_generation")+1;
    SetLocalInt(mod,"wb8_fill_generation",generation);
    WB8Animate(WBDTag("wb8_sluice"),TRUE);
    WB8Fill(0,generation);
}

void WB8Cart(int slot,object pc,string localLane)
{
    string lane=WB8Lane(slot);
    if (localLane!="" && lane!=localLane)
    {
        WBDTell(pc,"Nejdøív pøestav výhybku W na kolej k tomuto pracovišti.");
        return;
    }
    if (!ERCanBoard(0,7-slot))
    {
        WBDTell(pc,"Pøivolej nákladní klec. Bez ní vùz nemá kam dojet.");
        return;
    }
    if (EROccupied(0))
    {
        WBDTell(pc,"Pøed posunem vozíku musí osádka vystoupit z nákladní klece.");
        return;
    }
    object state=WBRCabinCart();
    object parked=WB8ParkedCart(slot,lane);
    int docked=GetIsObjectValid(state);
    if (docked && GetIsObjectValid(parked))
    {
        WBDTell(pc,"U zarážky už stojí jiný vozík. Zvol volnou vìtev nebo jiné patro.");
        return;
    }
    if (!docked) state=parked;
    if (!GetIsObjectValid(state))
    {
        WBDTell(pc,slot==6 ? "Na zvolené koleji vozík nestojí. Zkontroluj výhybku W."
                           : "U zarážky vozík nestojí. Mùžeš ho pøivézt nákladní klecí VA.");
        return;
    }
    if (!WBRCanMove(pc,state)) return;
    int last=GetLocalInt(WBDTag("wbr_end_"+lane),"wbr_last");
    if (last<2) return;
    object cart=GetLocalObject(state,"wbr_cart");
    if (docked && GetArea(cart)!=GetArea(WBRDock(slot)))
    {
        if (!WBRPark(WBRDock(slot),slot,TRUE,lane,state))
        {
            WBDTell(pc,"Vozík zùstal v kleci. Náklad se nedá bezpeènì pøesunout.");
            return;
        }
        cart=GetLocalObject(state,"wbr_cart");
    }
    SetLocalInt(GetModule(),"wbr_busy",TRUE);
    WBRAccess(cart,FALSE);
    WBRRoll(lane,docked ? 1 : last-1,docked ? last : 0,docked ? 1 : -1,slot,pc,state);
    WBDTell(pc,docked ? "Vozík míøí po koleji ke zarážce." : "Vozík míøí ke kleci.");
}

void WB8Use(object control,object pc)
{
    if (!WBDLiving(pc)) return;
    if (GetIsInCombat(pc))
    {
        WBDTell(pc,"Páku mùžeš bezpeènì použít po boji.");
        return;
    }
    if (GetDistanceBetween(pc,control)>5.0)
    {
        WBDTell(pc,"Pøistup blíž k páce.");
        return;
    }
    string op=GetLocalString(control,"wb8_op");
    string key=GetLocalString(control,"wb8_key");
    int slot=GetLocalInt(control,"wb8_slot");
    object mod=GetModule();
    if (op=="source")
    {
        WB8Sluice();
        WBDTell(pc,"Náhon bìží. Oba výtahy mají pohon.");
        return;
    }
    if (op=="secret")
    {
        WBDTell(pc,"Pojistka povolí servisní prùlez za kamenem.");
        ERMove(pc,WBDTag(slot ? "wb8_secrethi" : "wb8_secretlo"));
        return;
    }
    int lift=key=="a" ? 0 : 1;
    if ((op=="call" || op=="cart") && !ERPowered(lift))
    {
        WBDTell(pc,"Náhon stojí.");
        return;
    }
    if (WB8Busy(key))
    {
        WBDTell(pc,"Zaøízení je v pohybu. Poèkej, až dosedne.");
        return;
    }
    if (op=="call")
    {
        if (ERCanBoard(lift,7-slot)) return;
        if (EROccupied(lift)) WBDTell(pc,"Klec je obsazená.");
        else ERBegin(lift,7-slot,FALSE,pc);
        return;
    }
    if (op=="points")
    {
        int branch=(GetLocalInt(mod,"wb8_branch")+1)%3;
        SetLocalInt(mod,"wb8_branch",branch);
        SetObjectVisualTransform(WBDTag("wb8_switchblade"),OBJECT_VISUAL_TRANSFORM_ROTATE_X,
                                 branch==1 ? -19.0 : branch==2 ? 19.0 : 0.0,1,.6);
        WB8Animate(control,branch!=0);
        WBDTell(pc,branch==0 ? "Výhybka vede do východní èelby." :
                   branch==1 ? "Výhybka vede do západní èelby." : "Výhybka vede k servisní základnì.");
        return;
    }
    if (op=="cart") WB8Cart(slot,pc,GetLocalString(control,"wb8_lane"));
}

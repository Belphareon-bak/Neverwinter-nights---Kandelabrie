#include "er_core"

void Verdict(string check,int result)
{
    PrintString("ERTEST|"+check+"|"+ERId(result));
}

void CheckManual()
{
    Verdict("manual-recovery",!ERPowered(0) && !ERGet("remaining",0) &&
            !ERGet("brake",0) && ERGet("current",0)==1);
    PrintString("ERTEST|DONE");
}

void StartManual(object rider)
{
    Verdict("emergency-between-landings",ERRideHeight(0)<ERDeck(1)-.2);
    ERSet("valve",0,FALSE);
    ERFlow(0);
    ERStep(0);
    ERManual(rider,0);
    DelayCommand(4.5,CheckManual());
}

void CheckArrival()
{
    Verdict("freight-arrives",ERGet("current",0)==1 && !ERGet("remaining",0));
    Verdict("passenger-arrives",ERGet("current",1)==7 && !ERGet("remaining",1));
    object cage=GetLocalObject(GetModule(),"er_visible_a");
    Verdict("freight-cage-at-correct-stop",ERNear(cage,ERAt("cage",0,1),.2));
    object shaft=GetObjectByTag("er_shaft_a");
    object gate=GetObjectByTag("er_cgate_a");
    Verdict("animation-aligns-at-dock",
            fabs(GetObjectVisualTransform(shaft,OBJECT_VISUAL_TRANSFORM_TRANSLATE_Z)+ERDeck(1))<.03 &&
            GetObjectVisualTransform(gate,OBJECT_VISUAL_TRANSFORM_TRANSLATE_Z)>3.4);
    object rider=CreateObject(OBJECT_TYPE_CREATURE,"er_dagna",GetLocation(ERCabin(0)));
    ERBegin(0,0);
    DelayCommand(1.65,StartManual(rider));
}

void Restore(int pending,float height)
{
    Verdict("freight-brakes-and-holds",ERGet("brake",0) && ERGet("remaining",0)==pending &&
            fabs(ERRideHeight(0)-height)<.03);
    Verdict("closed-boarding-while-braked",!ERCanBoard(0,5) && !ERCanBoard(0,1));
    Verdict("passenger-independent",!ERGet("brake",1) && ERRideHeight(1)>ERDeck(5)+.2);
    SetLocalInt(GetModule(),"er_cistern",FALSE);
    ERFlow(0);
    ERFlow(1);
    Verdict("common-intake-stops-both",!ERPowered(0) && !ERPowered(1) && !ERBegin(1,2));
    SetLocalInt(GetModule(),"er_cistern",TRUE);
    ERSet("valve",0,TRUE);
    ERFlow(0);
    ERFlow(1);
    DelayCommand(9.8,CheckArrival());
}

void Interrupt()
{
    float height=ERRideHeight(0);
    Verdict("shaft-moves-before-loading",height<ERDeck(5)-.4 && ERGet("current",0)==5 &&
            GetObjectVisualTransform(GetObjectByTag("er_cgate_a"),OBJECT_VISUAL_TRANSFORM_TRANSLATE_Z)<.01 &&
            GetObjectVisualTransform(GetObjectByTag("er_shaft_a"),OBJECT_VISUAL_TRANSFORM_TRANSLATE_Z)>-ERDeck(5)+.4);
    ERSet("valve",0,FALSE);
    ERFlow(0);
    int pending=ERGet("remaining",0);
    DelayCommand(1.65,Restore(pending,height));
}

void Run()
{
    Verdict("enabled-at-entrance",ERPowered(0) && ERPowered(1) &&
            ERGet("current",0)==5 && ERGet("current",1)==5);
    int total=0;
    int triggers=0;
    int unblockedExits=0;
    int i;
    for (i=0;i<8;i++)
    {
        if (GetIsObjectValid(ERAt("landing",0,i)) && GetIsObjectValid(ERAt("landing",1,i)) &&
            GetIsObjectValid(ERAt("bell",0,i)) && GetIsObjectValid(ERAt("bell",1,i))) total++;
        int lift;
        for (lift=0;lift<2;lift++)
        {
            object gate=ERAt("board",lift,i);
            if (GetIsObjectValid(gate) && GetLocalInt(gate,"er_lift")==lift && GetLocalInt(gate,"er_floor")==i)
                triggers++;
            if (!ERAtBoardingThreshold(ERAt("landing",lift,i),gate)) unblockedExits++;
        }
    }
    Verdict("eight-complete-stops",total==8);
    Verdict("walking-thresholds-on-all-stops",triggers==16);
    Verdict("exits-outside-boarding-threshold",triggers==16 && unblockedExits==16);
    Verdict("boarding-only-at-current-stop",ERCanBoard(0,5) && ERCanBoard(1,5) &&
            !ERCanBoard(0,6) && !ERCanBoard(0,7) && !ERCanBoard(1,6) && !ERCanBoard(1,7));
    object key=GetFirstItemInInventory(GetObjectByTag("er_keybox"));
    Verdict("royal-key-in-chest",GetIsObjectValid(key) && GetTag(key)=="er_royalkey");
    int freight=ERBegin(0,1);
    int passenger=ERBegin(1,7);
    Verdict("both-depart",freight && passenger);
    Verdict("reject-inflight-destination",!ERBegin(0,6));
    DelayCommand(2.40,Interrupt());
}

void main()
{
    ExecuteScript("er_load",GetModule());
    DelayCommand(1.,Run());
}

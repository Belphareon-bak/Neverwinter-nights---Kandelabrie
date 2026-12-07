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

void CheckArrival()
{
    Verdict("freight-arrives",ERGet("current",0)==1 && !ERGet("remaining",0));
    Verdict("passenger-arrives",ERGet("current",1)==7 && !ERGet("remaining",1));
    object cage=GetLocalObject(GetModule(),"er_visible_a");
    Verdict("freight-cage-at-correct-stop",ERNear(cage,ERAt("cage",0,1),.2));
    object rider=CreateObject(OBJECT_TYPE_CREATURE,"er_dagna",GetLocation(ERCabin(0)));
    ERBegin(0,0);
    ERSet("valve",0,FALSE);
    ERFlow(0);
    ERStep(0);
    ERManual(rider,0);
    DelayCommand(3.1,CheckManual());
}

void Restore(int pending)
{
    Verdict("freight-brakes-and-holds",ERGet("brake",0) && ERGet("remaining",0)==pending);
    Verdict("passenger-independent",!ERGet("brake",1) && (ERGet("remaining",1)<10 || ERGet("current",1)==7));
    SetLocalInt(GetModule(),"er_cistern",FALSE);
    ERFlow(0);
    ERFlow(1);
    Verdict("common-intake-stops-both",!ERPowered(0) && !ERPowered(1) && !ERBegin(1,2));
    SetLocalInt(GetModule(),"er_cistern",TRUE);
    ERSet("valve",0,TRUE);
    ERFlow(0);
    ERFlow(1);
    DelayCommand(10.,CheckArrival());
}

void Run()
{
    Verdict("enabled-at-entrance",ERPowered(0) && ERPowered(1) &&
            ERGet("current",0)==5 && ERGet("current",1)==5);
    int total=0;
    int i;
    for (i=0;i<8;i++)
    {
        if (GetIsObjectValid(ERAt("landing",0,i)) && GetIsObjectValid(ERAt("landing",1,i)) &&
            GetIsObjectValid(ERAt("bell",0,i)) && GetIsObjectValid(ERAt("bell",1,i))) total++;
    }
    Verdict("eight-complete-stops",total==8);
    object key=GetFirstItemInInventory(GetObjectByTag("er_keybox"));
    Verdict("royal-key-in-chest",GetIsObjectValid(key) && GetTag(key)=="er_royalkey");
    int freight=ERBegin(0,1);
    int passenger=ERBegin(1,7);
    Verdict("both-depart",freight && passenger);
    Verdict("reject-inflight-destination",!ERBegin(0,6));
    ERSet("valve",0,FALSE);
    ERFlow(0);
    int pending=ERGet("remaining",0);
    DelayCommand(3.0,Restore(pending));
}

void main()
{
    ExecuteScript("er_load",GetModule());
    DelayCommand(1.,Run());
}

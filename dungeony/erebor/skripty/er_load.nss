#include "er_core"

void main()
{
    if (!GetLocalInt(OBJECT_SELF,"er_ready"))
    {
        SetLocalInt(OBJECT_SELF,"er_ready",TRUE);
        SetLocalInt(OBJECT_SELF,"er_cistern",TRUE);
        ERSet("valve",0,TRUE);
        ERSet("valve",1,TRUE);
        ERSet("current",0,5);
        ERSet("current",1,5);
        CreateItemOnObject("er_royalkey",GetObjectByTag("er_keybox"));
    }
    ERDock(0,ERGet("current",0));
    ERDock(1,ERGet("current",1));
    ERFlow(0);
    ERFlow(1);
    DelayCommand(.30,ExecuteScript("er_clock",OBJECT_SELF));
    PrintString("EREBOR|READY");
}

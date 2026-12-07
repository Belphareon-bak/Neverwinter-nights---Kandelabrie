#include "er_core"

void main()
{
    object pc=GetLastUsedBy();
    if (!GetIsPC(pc) || GetIsDead(pc) || !ERNear(pc,OBJECT_SELF,5.0)) return;
    string operation=GetLocalString(OBJECT_SELF,"er_action");
    int lift=GetLocalInt(OBJECT_SELF,"er_lift");
    int floor=GetLocalInt(OBJECT_SELF,"er_floor");
    if (operation=="bell")
    {
        if (ERGet("remaining",lift))
        {
            SendMessageToPC(pc,ERName(lift)+" · klec právě jede nebo ji drží brzda.");
            return;
        }
        if (ERGet("current",lift)==floor)
        {
            ERMove(pc,ERCabin(lift));
            PrintString("EREBOR|BOARD|"+ERName(lift)+"|"+ERFloor(floor));
            return;
        }
        if (ERBegin(lift,floor)) SendMessageToPC(pc,ERName(lift)+" · klec jede pro tebe.");
        else SendMessageToPC(pc,ERName(lift)+" · zkontroluj společný přítok a stavidlo v P+2.");
    }
    else if (operation=="panel")
    {
        SetLocalInt(pc,"er_lift_choice",lift);
        AssignCommand(pc,ActionStartConversation(OBJECT_SELF,"er_panel",TRUE,FALSE));
    }
    else if (operation=="exit")
    {
        if (ERGet("remaining",lift)) SendMessageToPC(pc,"Výstup blokuje brzda. Nejdřív dojeď na podestu.");
        else
        {
            int current=ERGet("current",lift);
            ERMove(pc,ERAt("landing",lift,current));
            PrintString("EREBOR|EXIT|"+ERName(lift)+"|"+ERFloor(current));
        }
    }
    else if (operation=="cistern")
    {
        object mod=GetModule();
        int wet=!GetLocalInt(mod,"er_cistern");
        SetLocalInt(mod,"er_cistern",wet);
        if (wet) SetName(OBJECT_SELF,"Přítok nádrže · otevřený");
        else SetName(OBJECT_SELF,"Přítok nádrže · zavřený");
        ERFlow(0);
        ERFlow(1);
        PrintString("EREBOR|INTAKE|"+ERId(wet));
    }
    else if (operation=="valve")
    {
        ERSet("valve",lift,!ERGet("valve",lift));
        ERFlow(lift);
        PrintString("EREBOR|VALVE|"+ERName(lift)+"|"+ERId(ERGet("valve",lift)));
    }
    else if (operation=="key")
    {
        if (!GetIsObjectValid(GetItemPossessedBy(pc,"er_royalkey")))
            CreateItemOnObject("er_royalkey",pc);
        SendMessageToPC(pc,"Na vnitřním háčku skříně je klíč k mříži královské pokladnice.");
    }
    else if (operation=="vault")
    {
        if (!GetIsObjectValid(GetItemPossessedBy(pc,"er_royalkey")))
        {
            SendMessageToPC(pc,"Mříž je zamčená. Znak ve štítku odpovídá skříni v královských komnatách.");
            return;
        }
        SetLocalInt(GetModule(),"er_vault",TRUE);
        PlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
        SetObjectVisualTransform(OBJECT_SELF,OBJECT_VISUAL_TRANSFORM_TRANSLATE_Z,3.8,1,1.2);
        DestroyObject(OBJECT_SELF,1.25);
        PrintString("EREBOR|VAULT");
    }
    else if (operation=="secret")
    {
        if (!GetLocalInt(GetModule(),"er_secret"))
        {
            SetLocalInt(GetModule(),"er_secret",TRUE);
            SetName(GetObjectByTag("er_secret_low"),"Odkrytý servisní průlez ke strojovně");
            SetName(GetObjectByTag("er_secret_hi"),"Odkrytý servisní průlez do chrámu");
            SetObjectVisualTransform(GetObjectByTag("er_secret_low"),OBJECT_VISUAL_TRANSFORM_TRANSLATE_X,-1.75,1,1.4);
            SetObjectVisualTransform(GetObjectByTag("er_secret_hi"),OBJECT_VISUAL_TRANSFORM_TRANSLATE_X,-1.75,1,1.4);
            SendMessageToPC(pc,"Tesané závaží odsune desku. Za ní vede krátký servisní průlez.");
            PrintString("EREBOR|SECRET|REVEAL");
            return;
        }
        ERMove(pc,GetObjectByTag(GetLocalString(OBJECT_SELF,"er_target")));
        PrintString("EREBOR|SECRET|PASS");
    }
    else if (operation=="ore")
    {
        string vein=GetTag(OBJECT_SELF);
        if (GetLocalInt(pc,vein)) SendMessageToPC(pc,"Vzorek z této žíly už máš vytěžený.");
        else
        {
            SetLocalInt(pc,vein,TRUE);
            CreateItemOnObject("er_mithrilore",pc);
            SendMessageToPC(pc,"Odštípl jsi vzorek mithrilové rudy. Lze naložit do schrány v kleci VA.");
            PrintString("EREBOR|ORE|"+vein);
        }
    }
    else if (operation=="read") SendMessageToPC(pc,GetDescription(OBJECT_SELF));
}

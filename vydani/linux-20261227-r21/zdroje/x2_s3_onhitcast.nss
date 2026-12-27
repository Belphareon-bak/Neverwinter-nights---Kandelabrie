
//::///////////////////////////////////////////////
//:: User Defined OnHitCastSpell code
//:: x2_s3_onhitcast
//:://////////////////////////////////////////////

#include "x2_inc_switches"

void main()
{
    object oItem;
    object oSpellTarget;
    object oSpellOrigin;

    // Naplneni promennych
    oSpellOrigin = OBJECT_SELF;
    oSpellTarget = GetSpellTargetObject();
    oItem = GetSpellCastItem();

    if (GetLocalInt(oItem, "wbmg_cap_onhit") && GetResRef(oSpellOrigin) == "wbmg_maugcap")
        ExecuteScript("wbmg_cap_hit", oSpellOrigin);

    // JEDY
    if (GetIsObjectValid(oItem))
    {
        ExecuteScript("poison_wpn_onhit", OBJECT_SELF);
    }

    // TAG-BASED SCRIPTS
    if (GetIsObjectValid(oItem))
    {
        if (GetModuleSwitchValue(MODULE_SWITCH_ENABLE_TAGBASED_SCRIPTS) == TRUE)
        {
            SetUserDefinedItemEventNumber(X2_ITEM_EVENT_ONHITCAST);
            int nRet = ExecuteScriptAndReturnInt(GetUserDefinedItemEventScriptName(oItem), OBJECT_SELF);

            if (nRet == X2_EXECUTE_SCRIPT_END)
            {
                return;
            }
        }
    }
}

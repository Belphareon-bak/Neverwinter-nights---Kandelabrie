
#include "habd_include"
#include "inc_dsystem"
#include "k1hen_raise_i"

void main()
{
    object oTarget = GetSpellTargetObject();

    if (!GetIsObjectValid(oTarget))
        return;

    object oPC = GetLocalObject(oTarget, "ds_player");

    SignalEvent(oTarget, EventSpellCastAt(OBJECT_SELF, SPELL_RESURRECTION, FALSE));

    // Vlastni mrtvola DSYSTEMU.
    if (GetIsObjectValid(oPC) && GetIsPC(oPC))
    {
        PlayerRaise_Resurrection(oPC);
        return;
    }

    if (K1HenRaise(oTarget, TRUE)) return;

    // Ostatni cile zpracuje HABD.
    HABDResurrectionSpell(oTarget);
}

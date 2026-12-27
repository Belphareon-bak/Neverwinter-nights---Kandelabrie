
#include "habd_include"
#include "inc_dsystem"
#include "k1hen_raise_i"

void main()
{
    object oTarget = GetSpellTargetObject();

    if (!GetIsObjectValid(oTarget))
        return;

    // Zjistime, zda je cil nase vlastni mrtvola.
    object oPC = GetLocalObject(oTarget, "ds_player");

    SignalEvent(oTarget, EventSpellCastAt(OBJECT_SELF, SPELL_RAISE_DEAD, FALSE));

    // Vlastni mrtvola: ozivime skutecneho hrace pres DSYSTEM.
    if (GetIsObjectValid(oPC) && GetIsPC(oPC))
    {
        PlayerRaise_RaiseDead(oPC);
        return;
    }

    if (K1HenRaise(oTarget, FALSE)) return;

    // Ostatni cile zpracuje HABD.
    HABDRaiseDeadSpell(oTarget);
}

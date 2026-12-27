#include "inc_dsystem"
#include "k1hen_raise_i"

void K1WaterRaiseWeak(object soul)
{
    if (GetTag(GetArea(soul)) != "ds_hell")
        return;

    if (GetIsDead(soul))
        ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectResurrection(), soul);
    PlayerRaise(soul, DEATH_RAISE_DEATH);
    SetCurrentHitPoints(soul, 1);
}

void main()
{
    object caster = GetItemActivator();
    object target = GetItemActivatedTarget();
    if (!GetIsObjectValid(target) || GetArea(target) != GetArea(caster))
    {
        SendMessageToPC(caster, "Použij živou vodu pøímo na tìlo padlého.");
        return;
    }

    int stronger = GetTag(GetItemActivated()) == "ATS_C_X104_N_B11";
    int spell = stronger ? SPELL_RESURRECTION : SPELL_RAISE_DEAD;
    object soul = GetLocalObject(target, "ds_player");
    if (GetIsPC(soul))
    {
        if (GetTag(GetArea(soul)) != "ds_hell" || GetLocalInt(soul, "k1f_voda_navrat"))
        {
            SendMessageToPC(caster, "Duši z tohoto tìla teï nelze pøivolat.");
            return;
        }

        SetLocalInt(soul, "k1f_voda_navrat", TRUE);
        DelayCommand(1.0, DeleteLocalInt(soul, "k1f_voda_navrat"));
        SignalEvent(target, EventSpellCastAt(caster, spell, FALSE));
        ApplyEffectAtLocation(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_IMP_RAISE_DEAD), GetLocation(target));
        if (stronger)
            PlayerRaise_Resurrection(soul);
        else
        {
            PlayerSoul_Shift(GetLocation(soul));
            RemoveAllEffect(soul);
            DelayCommand(DEATH_SOUL_SHIFT, K1WaterRaiseWeak(soul));
        }
        return;
    }

    if (K1HenRaise(target, stronger)) return;

    if (!GetIsDead(target))
    {
        SendMessageToPC(caster, "Živá voda pùsobí na tìlo padlého.");
        return;
    }

    SignalEvent(target, EventSpellCastAt(caster, spell, FALSE));
    ApplyEffectAtLocation(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_IMP_RAISE_DEAD), GetLocation(target));
    ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectResurrection(), target);
    if (stronger)
        ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectHeal(GetMaxHitPoints(target) + 10), target);
    HracZrusitEfekty(target);
    HracAplikovatEfektyTest(target);
}

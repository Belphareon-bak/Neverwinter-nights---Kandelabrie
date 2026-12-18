#include "x2_inc_switches"

const string HVD_BOOK_HOOK = "hvd_spell_gate";

void HVD_InstallBookGate()
{
    string previous = GetModuleOverrideSpellscript();
    if (previous == HVD_BOOK_HOOK) return;
    SetLocalString(GetModule(), "hvd_previous_spellhook", previous);
    SetModuleOverrideSpellscript(HVD_BOOK_HOOK);
}

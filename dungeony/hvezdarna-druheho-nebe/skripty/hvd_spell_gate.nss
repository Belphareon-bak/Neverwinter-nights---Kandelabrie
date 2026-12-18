#include "hvd_book_gate"

void main()
{
    object book = GetSpellCastItem();
    if (GetIsPC(OBJECT_SELF) && GetBaseItemType(book) == BASE_ITEM_BOOK &&
        GetStringLeft(GetResRef(book), 4) == "hvb_" &&
        GetSkillRank(SKILL_SPELLCRAFT, OBJECT_SELF, TRUE) < 20)
    {
        SetModuleOverrideSpellScriptFinished();
        SendMessageToPC(OBJECT_SELF, "Ithrenova kniha vyžaduje 20 bodů Čarozpytu.");
        itemproperty use = GetFirstItemProperty(book);
        while (GetIsItemPropertyValid(use))
        {
            if (GetItemPropertyType(use) == ITEM_PROPERTY_CAST_SPELL)
                DelayCommand(0.1, SetItemPropertyUsesPerDayRemaining(book, use, 1));
            use = GetNextItemProperty(book);
        }
        return;
    }

    string previous = GetLocalString(GetModule(), "hvd_previous_spellhook");
    if (previous != "" && previous != HVD_BOOK_HOOK) ExecuteScript(previous, OBJECT_SELF);
}

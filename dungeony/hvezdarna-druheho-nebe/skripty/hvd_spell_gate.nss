#include "hvd_book_gate"
#include "hvd_reward_level"

void HVD_RefundCast(object item, itemproperty use, int limit)
{
    if (!GetIsObjectValid(item)) return;
    int left = GetItemPropertyUsesPerDayRemaining(item, use);
    if (left < limit) SetItemPropertyUsesPerDayRemaining(item, use, left + 1);
}

void HVD_RefundItemSpell(object item, int spell)
{
    itemproperty use = GetFirstItemProperty(item);
    while (GetIsItemPropertyValid(use))
    {
        if (GetItemPropertyType(use) == ITEM_PROPERTY_CAST_SPELL &&
            StringToInt(Get2DAString("iprp_spells", "SpellIndex", GetItemPropertySubType(use))) == spell)
        {
            int cost = GetItemPropertyCostTableValue(use);
            if (cost >= 8 && cost <= 12) DelayCommand(0.1, HVD_RefundCast(item, use, cost - 7));
            return;
        }
        use = GetNextItemProperty(item);
    }
}

void main()
{
    object book = GetSpellCastItem();
    int level = HVD_BlockedGearLevel(OBJECT_SELF, book);
    if (level)
    {
        SetModuleOverrideSpellScriptFinished();
        HVD_ShowGearLevel(OBJECT_SELF, book, level);
        HVD_RefundItemSpell(book, GetSpellId());
        return;
    }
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

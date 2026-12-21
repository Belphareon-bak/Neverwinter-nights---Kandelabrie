#include "hvd_ioun"
#include "hvd_shape_seal"

void main()
{
    object stone = GetItemActivated();
    if (GetResRef(stone) == HVD_SHAPE_SEAL)
    {
        HVD_UseShapeSeal(GetItemActivator(), stone);
        return;
    }
    if (!GetLocalInt(stone, "hvd_ioun_kind") || HVD_UseIoun(GetItemActivator(), stone)) return;
    itemproperty use = GetFirstItemProperty(stone);
    while (GetIsItemPropertyValid(use))
    {
        if (GetItemPropertyType(use) == ITEM_PROPERTY_CAST_SPELL && GetItemPropertySubType(use) == 335)
            SetItemPropertyUsesPerDayRemaining(stone, use, 1);
        use = GetNextItemProperty(stone);
    }
}

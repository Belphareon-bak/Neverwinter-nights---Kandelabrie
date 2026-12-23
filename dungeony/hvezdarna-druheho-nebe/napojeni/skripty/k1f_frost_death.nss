#include "k1f_frost_share"

void main()
{
    object dragon = OBJECT_SELF;
    object area = GetArea(dragon);
    if (!GetLocalInt(area, "k1f_frost_defeated"))
    {
        object remains = CreateObject(OBJECT_TYPE_PLACEABLE, "k1f_frost_bones", GetLocation(dragon));
        if (GetIsObjectValid(remains))
        {
            SetObjectVisualTransform(remains, OBJECT_VISUAL_TRANSFORM_SCALE, 1.55);
            SetLocalInt(area, "k1f_frost_defeated", TRUE);
            object pc = GetFirstPC();
            while (GetIsObjectValid(pc))
            {
                if (!GetIsDM(pc) && !GetIsDead(pc) && GetArea(pc) == area && GetDistanceBetween(pc, dragon) <= 35.0)
                    FrostLootReserve(remains, pc);
                pc = GetNextPC();
            }
        }
    }
    ExecuteScript("nw_c2_default7", OBJECT_SELF);
}

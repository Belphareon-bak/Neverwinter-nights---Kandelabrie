#include "kf_world"

void main()
{
    int kind = GetLocalInt(OBJECT_SELF, "kf_kind");
    int id = GetLocalInt(OBJECT_SELF, "kf_event");
    int slot = GetLocalInt(OBJECT_SELF, "kf_slot");
    if (kind && id && slot)
    {
        KfSaveLoss(kind, id, slot);
        PrintString("KFWAR|FALL|" + KfNum(kind) + "|" + KfNum(id) + "|" + KfNum(slot));
    }
    DestroyObject(OBJECT_SELF, 5.0);
}

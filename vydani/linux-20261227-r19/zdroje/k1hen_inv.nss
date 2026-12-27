#include "k1hen_inc"

void main()
{
    object hen = OBJECT_SELF;
    object item = GetInventoryDisturbItem(hen);
    if (GetInventoryDisturbType(hen) == INVENTORY_DISTURB_TYPE_REMOVED && GetIsObjectValid(item))
    {
        if (GetLocalInt(item, "k1hen_kit_stock") && GetItemPossessor(item) != hen)
        {
            if (GetIsObjectValid(CopyItem(item, hen, TRUE)))
            {
                object other = GetItemPossessor(item);
                DestroyObject(item);
                if (K1HenOwner(other)) SendMessageToPC(other, "Výstroj půjčovny zůstává u žoldáka.");
            }
        }
        else if (GetLocalInt(item, "k1hen_drop_original"))
        {
            SetDroppableFlag(item, TRUE);
            DeleteLocalInt(item, "k1hen_drop_original");
        }
    }

    string original = GetLocalString(hen, "k1hen_prev_inv");
    if (original != "") ExecuteScript(original, hen);
    object owner = GetMaster(hen);
    if (K1HenOwner(owner) && K1HenActive(owner) == hen && K1HenSave(owner, hen))
    {
        ExportSingleCharacter(owner);
        object other = GetLastDisturbed();
        if (other != owner && K1HenOwner(other)) ExportSingleCharacter(other);
    }
}

#include "hvd_core"

void main()
{
    object player = GetClickingObject();
    if (!GetIsPC(player)) player = GetLastOpenedBy(OBJECT_SELF);
    if (GetIsPC(player) && GetTag(OBJECT_SELF) == "hvd_repairdoor")
        SendMessageToPCByStrRef(player, 7944); // Native message for a lock requiring a specific key.
    else if (GetIsPC(player))
        SendMessageToPC(player, "U patic slož tři pečetě a potvrď sestavu kamennou pákou.");
}

void main()
{
    object player = GetLastUsedBy();
    if (!GetIsPC(player)) return;
    if (GetIsObjectValid(GetItemPossessedBy(player, "wb8_seal"))) return;
    CreateItemOnObject("wb8_seal", player);
}

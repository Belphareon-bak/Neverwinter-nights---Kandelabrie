object HVD_StockItem(object chest, string resource, int stack = 1)
{
    if (!GetIsObjectValid(chest) || resource == "") return OBJECT_INVALID;
    object item = CreateItemOnObject(resource, chest, stack);
    if (GetItemPossessor(item) != chest)
    {
        if (GetIsObjectValid(item)) DestroyObject(item);
        return OBJECT_INVALID;
    }
    SetLocalString(item, "hvd_stock_from", GetTag(chest));
    SetLocalInt(item, "hvd_run", HVD_Run());
    return item;
}

void HVD_Stock(object chest, string resource, int quantity = 1)
{
    int count;
    for (count = 0; count < quantity; ++count) HVD_StockItem(chest, resource);
}

void HVD_ClearStock(string tag, int locked = FALSE)
{
    object chest = GetObjectByTag(tag);
    if (!GetIsObjectValid(chest)) return;
    object item = GetFirstItemInInventory(chest);
    while (GetIsObjectValid(item))
    {
        object next = GetNextItemInInventory(chest);
        if (GetLocalString(item, "hvd_stock_from") == tag) DestroyObject(item);
        item = next;
    }
    SetLocked(chest, locked);
}

void HVD_FillStores(int run, int restock)
{
    if (run != HVD_Run()) return;
    object desk = GetObjectByTag("kxh_study_desk");
    if (!GetIsObjectValid(GetItemPossessedBy(desk, "hvd_workkey"))) HVD_Stock(desk, "hvd_workkey");
    HVD_Stock(GetObjectByTag("hvd_mirror_case"), "hvd_mirror");

    if (restock)
    {
        object workshop = GetObjectByTag("hvd_work_cache");
        HVD_Stock(workshop, "hvd_brooch");
        HVD_Stock(workshop, "hvd_heal", 2);

        object guard = GetObjectByTag("hvd_guard_cache");
        HVD_Stock(guard, "hvd_glass");
        HVD_Stock(guard, "hvd_heal", 3);
    }

    if (GetLocalInt(HVD_Module(),"hvd_test_guide"))
    {
        object testCase = GetObjectByTag("hvd_test_case");
        HVD_Stock(testCase,"hvd_book_test");
        object testBook = GetItemPossessedBy(testCase,"hvd_book_test");
        if (GetIsObjectValid(testBook)) SetDescription(testBook,HVD_TestGuide());
    }
}

void HVD_ResetStores(int restock)
{
    HVD_ClearStock("hvd_mirror_case");
    if (restock)
    {
        HVD_ClearStock("hvd_work_cache");
        HVD_ClearStock("hvd_guard_cache");
        HVD_ClearStock("hvd_study_cache", TRUE);
    }
    else SetLocked(GetObjectByTag("hvd_study_cache"), TRUE);
    HVD_ClearStock("hvd_test_case");
    DelayCommand(0.15, HVD_FillStores(HVD_Run(), restock));
}

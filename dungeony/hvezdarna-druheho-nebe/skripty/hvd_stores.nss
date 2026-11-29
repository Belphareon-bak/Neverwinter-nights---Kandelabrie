const int HVD_REWARD_CATEGORIES = 6;

void HVD_Stock(object chest, string resource, int quantity = 1)
{
    if (!GetIsObjectValid(chest)) return;
    int count;
    for (count = 0; count < quantity; ++count)
    {
        object item = CreateItemOnObject(resource, chest);
        if (GetItemPossessor(item) == chest)
        {
            SetLocalString(item, "hvd_stock_from", GetTag(chest));
            SetLocalInt(item, "hvd_run", HVD_Run());
        }
    }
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

void HVD_FillStores(int run)
{
    if (run != HVD_Run()) return;
    object supply = GetObjectByTag("hvd_supply");
    HVD_Stock(supply, "hvd_sword");
    HVD_Stock(supply, "hvd_armor");
    HVD_Stock(supply, "hvd_shield");
    HVD_Stock(supply, "hvd_heal", 5);


    object desk = GetObjectByTag("kxh_study_desk");
    if (!GetIsObjectValid(GetItemPossessedBy(desk, "hvd_workkey"))) HVD_Stock(desk, "hvd_workkey");
    HVD_Stock(GetObjectByTag("hvd_mirror_case"), "hvd_mirror");

    object workshop = GetObjectByTag("hvd_work_cache");
    HVD_Stock(workshop, "hvd_brooch");
    HVD_Stock(workshop, "hvd_heal", 2);

    object guard = GetObjectByTag("hvd_guard_cache");
    HVD_Stock(guard, "hvd_glass");
    HVD_Stock(guard, "hvd_heal", 3);

    HVD_Stock(GetObjectByTag("hvd_walk_cache"),"hvd_glass");
    HVD_Stock(GetObjectByTag("hvd_walk_cache"),"hvd_heal",2);
    HVD_Stock(GetObjectByTag("hvd_study_cache"),"hvd_resist");
    HVD_Stock(GetObjectByTag("hvd_study_cache"),"hvd_glass");

    if (GetLocalInt(HVD_Module(),"hvd_test_guide"))
    {
        object testCase = GetObjectByTag("hvd_test_case");
        HVD_Stock(testCase,"hvd_book_test");
        object testBook = GetItemPossessedBy(testCase,"hvd_book_test");
        if (GetIsObjectValid(testBook)) SetDescription(testBook,HVD_TestGuide());
    }
}

void HVD_ResetStores()
{
    HVD_ClearStock("hvd_supply");
    HVD_ClearStock("hvd_mirror_case");
    HVD_ClearStock("hvd_work_cache");
    HVD_ClearStock("hvd_guard_cache");
    int category;
    for (category = 1; category <= HVD_REWARD_CATEGORIES; ++category)
        HVD_ClearStock("hvd_reward_" + IntToString(category), TRUE);
    HVD_ClearStock("hvd_walk_cache");
    HVD_ClearStock("hvd_study_cache", TRUE);
    HVD_ClearStock("hvd_test_case");
    DelayCommand(0.15, HVD_FillStores(HVD_Run()));
}

void HVD_FillReward(object chest, string resource, int wanted)
{
    object item = GetFirstItemInInventory(chest);
    while (GetIsObjectValid(item))
    {
        if (GetResRef(item) == resource && GetLocalString(item, "hvd_stock_from") == GetTag(chest))
            --wanted;
        item = GetNextItemInInventory(chest);
    }
    if (wanted > 0) HVD_Stock(chest, resource, wanted);
}

int HVD_RewardCount()
{
    int pending = 0;
    object player = GetFirstPC();
    while (GetIsObjectValid(player))
    {
        if (HVD_IsPlayer(player) && GetLocalInt(player, "hvd_final_reward") != HVD_Run()) ++pending;
        player = GetNextPC();
    }
    return pending;
}

void HVD_FillRewardChest(object chest)
{
    int pending = HVD_RewardCount();
    int count = GetLocalInt(chest, "reward_count");
    int index;
    for (index = 1; index <= count; ++index)
        HVD_FillReward(chest, GetLocalString(chest, "reward_" + IntToString(index)), pending);
}

void HVD_OpenRewardStores()
{
    int category;
    for (category = 1; category <= HVD_REWARD_CATEGORIES; ++category)
    {
        object chest = GetObjectByTag("hvd_reward_" + IntToString(category));
        HVD_FillRewardChest(chest);
        SetLocked(chest, FALSE);
    }
}

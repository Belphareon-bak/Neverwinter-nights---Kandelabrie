#include "hvd_final"

void main()
{
    object player = GetLastUsedBy();
    object target = OBJECT_SELF;
    object module = HVD_Module();
    if (!HVD_IsPlayer(player)) return;
    string operation = GetLocalString(target, "action");

    if (operation == "book")
    {
        HVD_TakeBook(player, GetLocalObject(target, "hvd_book_spot"));
        return;
    }
    if (operation == "study_latch" || operation == "study_anchor" ||
        operation == "rim_latch" || operation == "walk_latch")
    {
        if (operation != "study_latch" && GetHitDice(player) < HVD_SecretLevel())
        {
            SendMessageToPC(player, "Služební vybavení je přístupné od " + IntToString(HVD_SecretLevel()) + ". úrovně.");
            return;
        }
        if (operation == "study_anchor") HVD_Seal(player, 1);
        else
        {
            string flag = GetLocalString(target, "flag");
            if (!GetLocalInt(module, flag))
            {
                HVD_OpenPassage(flag);
                HVD_AreaMessage(GetArea(player), "Západka povolila a uvolnila služební průchod.");
            }
        }
        return;
    }
    if (operation == "recap")
    {
        HVD_Recap(player);
        return;
    }
    if (operation == "clue_copies")
    {
        object spot = GetNearestObjectByTag("hvd_find", target);
        if (GetLocalString(spot, "find") == "hvd_book_gate" &&
            GetLocalInt(spot, "hvd_book_taken") != HVD_Run()) HVD_TakeBook(player, spot);
        else HVD_ClueCopies(player);
        return;
    }
    if (operation == "seal")
    {
        HVD_Seal(player, GetLocalInt(target, "seal"));
        return;
    }
    if (operation == "gate_filter")
    {
        HVD_RotateFilter(player, GetLocalInt(target, "slot"));
        return;
    }
    if (operation == "gate")
    {
        HVD_OpenGate(player);
        return;
    }
    if (operation == "dial")
    {
        HVD_Dial(player, GetLocalInt(target, "dial"));
        return;
    }
    if (operation == "optics")
    {
        HVD_Optics(player);
        return;
    }
    if (operation == "rest")
    {
        HVD_Rest(player);
        return;
    }
    if (operation == "mount")
    {
        if (GetLocalInt(module, "hvd_repair_done")) HVD_LanternStatus(player);
        else if (HVD_Mount(player)) HVD_DivertLamp(player);
        return;
    }
    if (operation == "lantern")
    {
        HVD_LanternStatus(player);
        return;
    }
    if (operation == "divert")
    {
        HVD_DivertLamp(player);
        return;
    }
    if (operation == "repair_turn")
    {
        HVD_TurnRepair(player, GetLocalInt(target, "mirror"));
        return;
    }
    if (operation == "repair_door")
    {
        HVD_RepairDoorHint(player);
        return;
    }
    if (operation == "repair_outlet")
    {
        HVD_RepairOutletHint(player);
        return;
    }
    if (operation == "read")
    {
        SendMessageToPC(player, GetDescription(target));
        return;
    }
    if (operation == "testbeam")
    {
        HVD_TestOptics(player);
        return;
    }
    if (operation == "hall_switch")
    {
        HVD_HallSwitch(GetLocalInt(target,"control"));
    }
}

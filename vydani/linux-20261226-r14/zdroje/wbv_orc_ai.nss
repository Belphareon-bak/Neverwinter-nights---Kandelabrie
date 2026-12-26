#include "wbd_enc"

int WBVCanSee(object target)
{
    return GetObjectSeen(target) && LineOfSightObject(OBJECT_SELF, target);
}

int WBVNoticed(object target)
{
    return WBVCanSee(target) || GetObjectHeard(target);
}

object WBVEnemy()
{
    object target = WBDPursuitTarget(OBJECT_SELF);
    if (GetIsObjectValid(target) && GetIsEnemy(target) && WBVNoticed(target)) return target;

    target = OBJECT_INVALID;
    object area = GetArea(OBJECT_SELF);
    float reach = 1000000.0;
    object player = GetFirstPC();
    while (GetIsObjectValid(player))
    {
        if (WBDLiving(player) && GetArea(player) == area && GetIsEnemy(player))
        {
            float distance = GetDistanceToObject(player);
            if (distance < reach && WBVNoticed(player))
            {
                target = player;
                reach = distance;
            }
        }
        player = GetNextPC();
    }
    return target;
}

object WBVPickWeapon(float distance)
{
    if (!GetLocalInt(OBJECT_SELF, "wbv_archer")) return OBJECT_INVALID;
    object equipped = GetItemInSlot(INVENTORY_SLOT_RIGHTHAND);
    int bow = GetResRef(equipped) == "wbv_luk";
    int arrows = GetIsObjectValid(GetItemInSlot(INVENTORY_SLOT_ARROWS));
    if (bow && (!arrows || distance < 2.8)) return GetItemPossessedBy(OBJECT_SELF, "wbv_sekera");
    if (!bow && arrows && distance > 7.5) return GetItemPossessedBy(OBJECT_SELF, "wbv_luk");
    return OBJECT_INVALID;
}

void WBVSearch(location contact, int clearPursuit)
{
    if (!clearPursuit && GetCurrentAction() == ACTION_MOVETOPOINT) return;
    ClearAllActions(TRUE);
    ActionMoveToLocation(contact, TRUE);
}

void main()
{
    if (GetIsDead(OBJECT_SELF)) return;

    object target = WBVEnemy();
    if (!GetIsObjectValid(target))
    {
        if (GetLocalInt(OBJECT_SELF, "wbv_has_contact"))
        {
            DeleteLocalInt(OBJECT_SELF, "wbv_has_contact");
            DeleteLocalObject(OBJECT_SELF, "wbmg_hunted");
            DeleteLocalInt(OBJECT_SELF, "wbv_saw_target");
            WBVSearch(GetLocalLocation(OBJECT_SELF, "wbv_contact"), TRUE);
        }
        return;
    }

    location contact = GetLocation(target);
    SetLocalInt(OBJECT_SELF, "wbv_has_contact", TRUE);
    SetLocalLocation(OBJECT_SELF, "wbv_contact", contact);
    SetLocalObject(OBJECT_SELF, "wbmg_hunted", target);
    int sawTarget = GetLocalInt(OBJECT_SELF, "wbv_saw_target");
    if (!WBVCanSee(target))
    {
        DeleteLocalInt(OBJECT_SELF, "wbv_saw_target");
        WBVSearch(contact, sawTarget);
        return;
    }
    SetLocalInt(OBJECT_SELF, "wbv_saw_target", TRUE);

    float distance = GetDistanceToObject(target);
    object weapon = WBVPickWeapon(distance);
    int move = distance > 25.0;
    int currentAction = GetCurrentAction();
    if (!GetIsObjectValid(weapon))
    {
        if (sawTarget && move && currentAction == ACTION_MOVETOPOINT) return;
        if (!move && GetAttackTarget(OBJECT_SELF) == target && currentAction == ACTION_ATTACKOBJECT) return;
    }

    ClearAllActions(TRUE);
    if (GetIsObjectValid(weapon)) ActionEquipItem(weapon, INVENTORY_SLOT_RIGHTHAND);
    if (move)
    {
        int bow = GetResRef(GetItemInSlot(INVENTORY_SLOT_RIGHTHAND)) == "wbv_luk";
        ActionMoveToObject(target, TRUE, bow ? 15.0 : 2.1);
    }
    SetIsTemporaryEnemy(target, OBJECT_SELF);
    ActionAttack(target);
}

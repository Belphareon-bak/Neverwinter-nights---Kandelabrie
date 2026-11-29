#include "kxh_pruchod"

int CrossesThreshold(object player, object gate, vector pos)
{
    if (!GetIsObjectValid(gate)) return FALSE;
    if (pos.x < GetLocalFloat(gate, "x0") || pos.x > GetLocalFloat(gate, "x1") ||
        pos.y < GetLocalFloat(gate, "y0") || pos.y > GetLocalFloat(gate, "y1") ||
        fabs(pos.z - GetPosition(gate).z) > 3.1) return FALSE;

    return KXH_Travel(player, gate);
}
void FollowThresholds(object player, object area, int visit, object first, object second)
{
    if (!GetIsObjectValid(player) || GetArea(player) != area || GetLocalInt(player, "kv_visit") != visit)
        return;

    vector pos = GetPosition(player);
    if (!GetIsDead(player) && (CrossesThreshold(player, first, pos) || CrossesThreshold(player, second, pos)))
        DelayCommand(.8, FollowThresholds(player, area, visit, first, second));
    else
        DelayCommand(.20, FollowThresholds(player, area, visit, first, second));
}
void main()
{
    object player = GetEnteringObject();
    if (!GetIsPC(player)) return;
    object area = OBJECT_SELF;
    if (GetTag(area) != "hvd_rim")
    {
        SetCameraFlags(player, CAMERA_FLAG_ENABLE_COLLISION);
        SetCameraHeight(player, 2.85);
    }
    if (GetTag(area) == "hvd_camp" && !GetLocalInt(player, "kv_at_camp"))
    {
        SetLocalInt(player, "kv_at_camp", TRUE);
        SendMessageToPC(player, "Za sedlem leží Horský tábor. V závětří u ohniště si můžeš odpočinout.");
    }

    // Click-to-move also uses the native linked trigger. Direct movement
    // can cross its polygon without dispatching that trigger's enter event.
    int visit = GetLocalInt(player, "kv_visit") + 1;
    SetLocalInt(player, "kv_visit", visit);
    object first = OBJECT_INVALID;
    object second = OBJECT_INVALID;
    object item = GetFirstObjectInArea(area);
    while (GetIsObjectValid(item))
    {
        if (GetObjectType(item) == OBJECT_TYPE_TRIGGER && GetStringLeft(GetTag(item), 3) == "kv_" && GetLocalString(item, "landing") != "")
        {
            if (GetIsObjectValid(first))
            {
                second = item;
                break;
            }
            first = item;
        }
        item = GetNextObjectInArea(area);
    }
    DelayCommand(.20, FollowThresholds(player, area, visit, first, second));
}

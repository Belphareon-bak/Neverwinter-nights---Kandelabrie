#include "kf_world"

void main()
{
    struct KfWar war = KfReadWar();
    if (!GetLocalInt(OBJECT_SELF, "kf_enabled") || !war.phase)
    {
        DeleteLocalInt(OBJECT_SELF, "kf_raid_clock");
        return;
    }
    int now = KfNow();
    if (now > 0) KfAdvanceRaid(war, now);
    // Aktivní výpad má vlastní takt nezávislý na aktualizaci světa.
    DelayCommand(2.0, ExecuteScript("kf_raid_tick", OBJECT_SELF));
}

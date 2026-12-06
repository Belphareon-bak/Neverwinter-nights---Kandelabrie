#include "kf_world"

void main()
{
    int award = GetLocalInt(OBJECT_SELF, "kf_xp_award");
    DeleteLocalInt(OBJECT_SELF, "kf_xp_award");
    if (award > 0 && GetIsPC(OBJECT_SELF) && GetLocalInt(GetModule(), "kf_enabled"))
        KfTakePaidXP(OBJECT_SELF, award);
}

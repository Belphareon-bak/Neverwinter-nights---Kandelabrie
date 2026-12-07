#include "kf_world"

void main()
{
    string previous = GetLocalString(OBJECT_SELF, "kf_previous_enter");
    if (previous != "") ExecuteScript(previous, OBJECT_SELF);
    KfRaidAreaEnter(GetEnteringObject());
}

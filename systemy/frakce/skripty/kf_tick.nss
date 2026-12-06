#include "kf_world"

void main()
{
    ExecuteScript("_ev_onheartbeat", OBJECT_SELF);
    KfUpdate();
}

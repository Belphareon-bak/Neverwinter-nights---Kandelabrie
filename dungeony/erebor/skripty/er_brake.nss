#include "er_core"

void main()
{
    object pc=GetPCSpeaker();
    ERManual(pc,GetLocalInt(pc,"er_lift_choice"));
}

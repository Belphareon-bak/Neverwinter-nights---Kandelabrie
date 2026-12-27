#include "k1at_equip"

void main()
{
    ExecuteScript("k1f_enter", OBJECT_SELF);
    ExecuteScript("k1hen_login", OBJECT_SELF);
    DelayCommand(1.0, K1ATGear(GetEnteringObject()));
}

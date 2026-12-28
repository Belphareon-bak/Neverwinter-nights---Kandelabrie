#include "k1at_equip"

void main()
{
    object owner=GetEnteringObject();
    if (GetIsPC(owner) && !GetIsDM(owner)) ExecuteScript("k23_oldarmor",owner);
    ExecuteScript("k1f_enter", OBJECT_SELF);
    ExecuteScript("k1hen_login", OBJECT_SELF);
    DelayCommand(1.0, K1ATGear(GetEnteringObject()));
}

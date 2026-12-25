#include "x2_inc_treasure"
#include "nw_o2_coninclude"
#include "x2_inc_compon"

void main()
{
    craft_drop_placeable();
    if (GetLocalInt(OBJECT_SELF, "k1h_picked")) return;

    string item = GetLocalString(OBJECT_SELF, "k1h_item");
    int minimum = GetLocalInt(OBJECT_SELF, "k1h_min_yield");
    int maximum = GetLocalInt(OBJECT_SELF, "k1h_max_yield");
    int interval = GetLocalInt(OBJECT_SELF, "k1h_reset");
    if (item == "" || minimum < 1 || maximum < minimum || interval < 1) return;

    object herbs = CreateItemOnObject(item, OBJECT_SELF, minimum + Random(maximum - minimum + 1));
    if (!GetIsObjectValid(herbs)) return;
    SetLocalInt(OBJECT_SELF, "k1h_picked", TRUE);
    ShoutDisturbed();
    DelayCommand(IntToFloat(interval), DeleteLocalInt(OBJECT_SELF, "k1h_picked"));
}

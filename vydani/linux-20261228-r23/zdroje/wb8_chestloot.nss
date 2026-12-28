#include "k23_loot_i"
void main()
{
    object chest=OBJECT_SELF;
    if (GetLocalInt(chest,"wb8_rolled") || !GetIsPC(GetLastOpenedBy())) return;
    SetLocalInt(chest,"wb8_rolled",TRUE);
    int treasury=GetTag(chest)=="wb8_tresloot";
    if (d100()>(treasury ? 10 : 33)) return;

    string suffix=treasury ? "_09" : "_08";
    string stone;
    switch (Random(7))
    {
        case 0: stone="kamenslot_05"+suffix; break;
        case 1: stone="kamenslot_06"+suffix; break;
        case 2: stone="kamenslot_07"+suffix; break;
        case 3: stone="kamenslot_09"+suffix; break;
        case 4: stone="kamenslot_10"+suffix; break;
        case 5: stone="kamenslot_13"+suffix; break;
        default: stone=treasury ? "kamenslot_at4" : "kamenslot_at3"; break;
    }
    K23Remember(chest,CreateItemOnObject(stone,chest));
}

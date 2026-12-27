const int K1_ZV_SECOND = 20;
const int K1_ZV_GOLD_MIN = 3000;
const int K1_ZV_GOLD_MAX = 6000;
const int K1_BZ_GOLD_MIN = 2000;
const int K1_BZ_GOLD_MAX = 3000;
const int K1_BZ_EXCEPTIONAL = 30;
const int K1_BZ_GEM_CHANCE = 10;

const int K1_ZV_COUNT = 52;

struct K1ZVReward { string blueprint; int kind; int mask; int elements; int staff; };

struct K1ZVReward K1ZVDescribe(int index)
{
    struct K1ZVReward reward;
    switch (index)
    {
        case 0:
            reward.blueprint = "k1zv_loot01";
            reward.kind = 1;
            reward.mask = 280;
            reward.elements = 2;
            reward.staff = 0;
            break;
        case 1:
            reward.blueprint = "k1zv_loot02";
            reward.kind = 1;
            reward.mask = 28;
            reward.elements = 2;
            reward.staff = 0;
            break;
        case 2:
            reward.blueprint = "k1zv_loot03";
            reward.kind = 1;
            reward.mask = 23;
            reward.elements = 2;
            reward.staff = 0;
            break;
        case 3:
            reward.blueprint = "k1zv_loot04";
            reward.kind = 1;
            reward.mask = 3;
            reward.elements = 2;
            reward.staff = 0;
            break;
        case 4:
            reward.blueprint = "k1zv_loot05";
            reward.kind = 1;
            reward.mask = 1;
            reward.elements = 2;
            reward.staff = 0;
            break;
        case 5:
            reward.blueprint = "k1zv_loot06";
            reward.kind = 1;
            reward.mask = 24;
            reward.elements = 2;
            reward.staff = 0;
            break;
        case 6:
            reward.blueprint = "k1zv_loot07";
            reward.kind = 1;
            reward.mask = 133;
            reward.elements = 2;
            reward.staff = 0;
            break;
        case 7:
            reward.blueprint = "k1zv_loot08";
            reward.kind = 1;
            reward.mask = 3;
            reward.elements = 2;
            reward.staff = 0;
            break;
        case 8:
            reward.blueprint = "k1zv_loot09";
            reward.kind = 1;
            reward.mask = 5;
            reward.elements = 2;
            reward.staff = 0;
            break;
        case 9:
            reward.blueprint = "k1zv_loot10";
            reward.kind = 1;
            reward.mask = 5;
            reward.elements = 2;
            reward.staff = 0;
            break;
        case 10:
            reward.blueprint = "k1zv_loot11";
            reward.kind = 1;
            reward.mask = 1;
            reward.elements = 2;
            reward.staff = 0;
            break;
        case 11:
            reward.blueprint = "k1zv_loot12";
            reward.kind = 1;
            reward.mask = 1;
            reward.elements = 2;
            reward.staff = 0;
            break;
        case 12:
            reward.blueprint = "k1zv_loot13";
            reward.kind = 1;
            reward.mask = 64;
            reward.elements = 2;
            reward.staff = 0;
            break;
        case 13:
            reward.blueprint = "k1zv_loot14";
            reward.kind = 1;
            reward.mask = 65;
            reward.elements = 2;
            reward.staff = 0;
            break;
        case 14:
            reward.blueprint = "k1zv_loot15";
            reward.kind = 1;
            reward.mask = 65;
            reward.elements = 2;
            reward.staff = 0;
            break;
        case 15:
            reward.blueprint = "k1zv_loot16";
            reward.kind = 1;
            reward.mask = 67;
            reward.elements = 2;
            reward.staff = 0;
            break;
        case 16:
            reward.blueprint = "k1zv_loot17";
            reward.kind = 1;
            reward.mask = 32;
            reward.elements = 2;
            reward.staff = 0;
            break;
        case 17:
            reward.blueprint = "k1zv_loot18";
            reward.kind = 1;
            reward.mask = 9;
            reward.elements = 2;
            reward.staff = 0;
            break;
        case 18:
            reward.blueprint = "k1zv_loot19";
            reward.kind = 1;
            reward.mask = 129;
            reward.elements = 2;
            reward.staff = 0;
            break;
        case 19:
            reward.blueprint = "k1zv_loot20";
            reward.kind = 1;
            reward.mask = 3;
            reward.elements = 2;
            reward.staff = 0;
            break;
        case 20:
            reward.blueprint = "k1zv_loot21";
            reward.kind = 1;
            reward.mask = 12;
            reward.elements = 2;
            reward.staff = 0;
            break;
        case 21:
            reward.blueprint = "k1zv_loot22";
            reward.kind = 1;
            reward.mask = 5;
            reward.elements = 2;
            reward.staff = 0;
            break;
        case 22:
            reward.blueprint = "k1zv_loot23";
            reward.kind = 1;
            reward.mask = 268;
            reward.elements = 2;
            reward.staff = 0;
            break;
        case 23:
            reward.blueprint = "k1zv_loot24";
            reward.kind = 1;
            reward.mask = 5;
            reward.elements = 2;
            reward.staff = 0;
            break;
        case 24:
            reward.blueprint = "k1zv_loot25";
            reward.kind = 1;
            reward.mask = 256;
            reward.elements = 2;
            reward.staff = 1;
            break;
        case 25:
            reward.blueprint = "k1zv_loot26";
            reward.kind = 2;
            reward.mask = 67;
            reward.elements = 2;
            reward.staff = 0;
            break;
        case 26:
            reward.blueprint = "k1zv_loot27";
            reward.kind = 2;
            reward.mask = 67;
            reward.elements = 2;
            reward.staff = 0;
            break;
        case 27:
            reward.blueprint = "k1zv_loot28";
            reward.kind = 2;
            reward.mask = 67;
            reward.elements = 2;
            reward.staff = 0;
            break;
        case 28:
            reward.blueprint = "k1zv_loot29";
            reward.kind = 2;
            reward.mask = 67;
            reward.elements = 2;
            reward.staff = 0;
            break;
        case 29:
            reward.blueprint = "k1zv_loot30";
            reward.kind = 2;
            reward.mask = 256;
            reward.elements = 2;
            reward.staff = 0;
            break;
        case 30:
            reward.blueprint = "k1zv_loot31";
            reward.kind = 3;
            reward.mask = 67;
            reward.elements = 0;
            reward.staff = 0;
            break;
        case 31:
            reward.blueprint = "k1zv_loot32";
            reward.kind = 3;
            reward.mask = 67;
            reward.elements = 0;
            reward.staff = 0;
            break;
        case 32:
            reward.blueprint = "k1zv_loot33";
            reward.kind = 4;
            reward.mask = 1;
            reward.elements = 0;
            reward.staff = 0;
            break;
        case 33:
            reward.blueprint = "k1zv_loot34";
            reward.kind = 4;
            reward.mask = 3;
            reward.elements = 0;
            reward.staff = 0;
            break;
        case 34:
            reward.blueprint = "k1zv_loot35";
            reward.kind = 4;
            reward.mask = 12;
            reward.elements = 0;
            reward.staff = 0;
            break;
        case 35:
            reward.blueprint = "k1zv_loot36";
            reward.kind = 4;
            reward.mask = 40;
            reward.elements = 0;
            reward.staff = 0;
            break;
        case 36:
            reward.blueprint = "k1zv_loot37";
            reward.kind = 4;
            reward.mask = 16;
            reward.elements = 0;
            reward.staff = 0;
            break;
        case 37:
            reward.blueprint = "k1zv_loot38";
            reward.kind = 4;
            reward.mask = 194;
            reward.elements = 0;
            reward.staff = 0;
            break;
        case 38:
            reward.blueprint = "k1zv_loot39";
            reward.kind = 4;
            reward.mask = 256;
            reward.elements = 0;
            reward.staff = 0;
            break;
        case 39:
            reward.blueprint = "k1zv_loot40";
            reward.kind = 5;
            reward.mask = 3;
            reward.elements = 1;
            reward.staff = 0;
            break;
        case 40:
            reward.blueprint = "k1zv_loot41";
            reward.kind = 5;
            reward.mask = 44;
            reward.elements = 1;
            reward.staff = 0;
            break;
        case 41:
            reward.blueprint = "k1zv_loot42";
            reward.kind = 5;
            reward.mask = 511;
            reward.elements = 1;
            reward.staff = 0;
            break;
        case 42:
            reward.blueprint = "k1zv_loot43";
            reward.kind = 5;
            reward.mask = 264;
            reward.elements = 1;
            reward.staff = 0;
            break;
        case 43:
            reward.blueprint = "k1zv_loot44";
            reward.kind = 5;
            reward.mask = 224;
            reward.elements = 1;
            reward.staff = 0;
            break;
        case 44:
            reward.blueprint = "k1zv_loot45";
            reward.kind = 5;
            reward.mask = 274;
            reward.elements = 1;
            reward.staff = 0;
            break;
        case 45:
            reward.blueprint = "k1zv_loot46";
            reward.kind = 5;
            reward.mask = 511;
            reward.elements = 1;
            reward.staff = 0;
            break;
        case 46:
            reward.blueprint = "k1zv_loot47";
            reward.kind = 6;
            reward.mask = 511;
            reward.elements = 1;
            reward.staff = 0;
            break;
        case 47:
            reward.blueprint = "k1zv_loot48";
            reward.kind = 6;
            reward.mask = 227;
            reward.elements = 1;
            reward.staff = 0;
            break;
        case 48:
            reward.blueprint = "k1zv_loot49";
            reward.kind = 6;
            reward.mask = 7;
            reward.elements = 1;
            reward.staff = 0;
            break;
        case 49:
            reward.blueprint = "k1zv_loot50";
            reward.kind = 6;
            reward.mask = 44;
            reward.elements = 1;
            reward.staff = 0;
            break;
        case 50:
            reward.blueprint = "k1zv_loot51";
            reward.kind = 6;
            reward.mask = 224;
            reward.elements = 1;
            reward.staff = 0;
            break;
        case 51:
            reward.blueprint = "k1zv_loot52";
            reward.kind = 6;
            reward.mask = 274;
            reward.elements = 1;
            reward.staff = 0;
            break;
    }
    return reward;
}

const int K1_BZ_AXE_COUNT = 5;

string K1BZAxe(int index)
{
    switch (index)
    {
        case 0: return "k1bz_loot01";
        case 1: return "k1bz_loot02";
        case 2: return "k1bz_loot03";
        case 3: return "k1bz_loot04";
        case 4: return "k1bz_loot05";
    }
    return "";
}

const int K1_BZ_ARMOR_COUNT = 4;

string K1BZArmor(int index)
{
    switch (index)
    {
        case 0: return "k1bz_loot06";
        case 1: return "k1bz_loot07";
        case 2: return "k1bz_loot08";
        case 3: return "k1bz_loot09";
    }
    return "";
}

const int K1_BZ_SHIELD_COUNT = 3;

string K1BZShield(int index)
{
    switch (index)
    {
        case 0: return "k1bz_loot10";
        case 1: return "k1bz_loot11";
        case 2: return "k1bz_loot12";
    }
    return "";
}

const int K1_BZ_GEM_COUNT = 6;

string K1BZGem(int index)
{
    switch (index)
    {
        case 0: return "kamenslot_05_14";
        case 1: return "kamenslot_06_14";
        case 2: return "kamenslot_07_14";
        case 3: return "kamenslot_09_14";
        case 4: return "kamenslot_10_14";
        case 5: return "kamenslot_13_14";
    }
    return "";
}

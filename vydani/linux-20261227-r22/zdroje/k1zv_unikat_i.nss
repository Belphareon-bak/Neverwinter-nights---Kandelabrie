// Keep the original Weapon45 rolls for distinctive items from the tower chest.
string K1ZVOriginalItem(int roll)
{
    switch (roll)
    {
        case 0: case 1: return "nw_wswmls006";
        case 4: return "nw_wswmdg005";
        case 6: return "x2_wswmbs006";
        case 7: return "nw_wswmbs004";
        case 9: return "nw_wswmka004";
        case 14: return "nw_wplmhb006";
        case 17: return "nw_wplmss004";
        case 19: return "nw_wplmhb009";
        case 20: return "nw_wplmsc004";
        case 22: return "x2_it_crewpwhip2";
        case 26: return "x2_wmgst001";
        case 27: return "x2_it_wmgrd001";
        case 28: return "nw_wmgmrd005";
        case 31: return "x2_wdbmqs006";
        case 34: return "x2_wdbmqs007";
        case 41: return "nw_wbwmln003";
        case 44: return "nw_wbwmxl006";
        case 48: return "nw_wbwmxh006";
        case 54: return "nw_wblmfl009";
        case 55: return "nw_wblmhw004";
        case 56: return "x2_wblmhw006";
    }
    return "";
}

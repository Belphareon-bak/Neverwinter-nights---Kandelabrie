string KXH_BookWord(string text, string marker, string word)
{
    int index = FindSubString(text, marker);
    if (index < 0) return text;
    int after = index + GetStringLength(marker);
    return GetStringLeft(text, index) + word + GetSubString(text, after, GetStringLength(text) - after);
}

string KXH_BookClue(string text, int clue)
{
    object module = HVD_Module();
    int seals = GetLocalInt(module, "hvd_order");
    int filters = GetLocalInt(module, "hvd_lens_order");
    int west = HVD_Digit(seals, 1);
    int latch = HVD_ShutterSign(seals);
    if (clue == 1)
    {
        string pair = west < latch ? HVD_Sign(west) + " a " + HVD_Sign(latch)
                                   : HVD_Sign(latch) + " a " + HVD_Sign(west);
        text = KXH_BookWord(text, "{dvojice raznic}", pair);
        text = KXH_BookWord(text, "{pečeť do západního sloupu}", HVD_Sign(west));
        return KXH_BookWord(text, "{pečeť se zákazem}", HVD_Sign(latch));
    }
    if (clue == 2)
    {
        text = KXH_BookWord(text, "{levá sousední pečeť}", HVD_Sign(HVD_Digit(seals, 2)));
        text = KXH_BookWord(text, "{pravá sousední pečeť}", HVD_Sign(HVD_Digit(seals, 3)));
        return KXH_BookWord(text, "{clona nad levou pečetí}", HVD_FilterName(HVD_Digit(filters, 2)));
    }
    text = KXH_BookWord(text, "{clona s otiskem}", HVD_FilterName(HVD_Digit(filters, 1)));
    return KXH_BookWord(text, "{clona východně od otisku}", HVD_FilterName(HVD_Digit(filters, 3)));
}

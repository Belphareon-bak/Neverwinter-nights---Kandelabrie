const string KXH_SAFE_TAG = "hvd_study_cache";
const string KXH_SAFE_VARIANT = "kxh_safe_variant";
const string KXH_SAFE_MARK = "\n\nS. V. · ";

void KXH_DrawSafePassword()
{
    object safe = GetObjectByTag(KXH_SAFE_TAG);
    int count = GetLocalInt(safe, "kxh_safe_count");
    if (!count) return;

    // Five bits store the previous draw. The other bits record the unused choices.
    // Update the history key when the pool changes order or meaning.
    int history = GetCampaignInt("hvezdarna_nebe", "safe_draw_v1");
    int previous = history % 32;
    int all = (1 << count) - 1;
    int remaining = (history / 32) & all;
    int choices = remaining;
    if (!remaining)
    {
        remaining = all;
        choices = all;
        if (count > 1 && previous > 0 && previous <= count)
            choices = choices & ~(1 << (previous - 1));
    }

    int id;
    int variant;
    int seen;
    for (id = 1; id <= count; ++id)
    {
        if ((choices & (1 << (id - 1))) && Random(++seen) == 0) variant = id;
    }
    remaining = remaining & ~(1 << (variant - 1));
    SetCampaignInt("hvezdarna_nebe", "safe_draw_v1", remaining * 32 + variant);
    SetLocalInt(GetModule(), KXH_SAFE_VARIANT, variant);
}

string KXH_SafeBookText(string text, string resource)
{
    int variant = GetLocalInt(GetModule(), KXH_SAFE_VARIANT);
    if (!variant) return text;
    string mark = GetLocalString(GetObjectByTag(KXH_SAFE_TAG),
        "kxh_safe_mark_" + IntToString(variant) + "_" + resource);
    if (mark == "") return text;

    int oldMark = FindSubString(text, KXH_SAFE_MARK);
    if (oldMark != -1) text = GetStringLeft(text, oldMark);
    return text + KXH_SAFE_MARK + mark;
}

string KXH_NormalizeSafeWord(string text)
{
    string accented = "áčďéěíňóřšťúůýžÁČĎÉĚÍŇÓŘŠŤÚŮÝŽ";
    string plain = "ACDEEINORSTUUYZACDEEINORSTUUYZ";
    string word;
    int index;
    for (index = 0; index < GetStringLength(text); ++index)
    {
        string letter = GetSubString(text, index, 1);
        if (letter == " ") continue;
        int accent = FindSubString(accented, letter);
        word += accent == -1 ? GetStringUpperCase(letter) : GetSubString(plain, accent, 1);
    }
    return word;
}

int KXH_SafeAccepts(object safe, string entered)
{
    int variant = GetLocalInt(GetModule(), KXH_SAFE_VARIANT);
    // An expedition saved before the rotating passwords used the original clues.
    string expected = !variant ? "SLUNOVRAT" :
        GetLocalString(safe, "kxh_safe_word_" + IntToString(variant));
    return expected != "" && KXH_NormalizeSafeWord(entered) == expected;
}

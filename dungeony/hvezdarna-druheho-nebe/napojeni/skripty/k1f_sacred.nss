void main()
{
    object pc = GetLastUsedBy();
    if (GetIsPC(pc))
        SendMessageToPC(pc, "Tato stezka je posvátná. Kráčet po ní smějí jen vyvolení.");
}

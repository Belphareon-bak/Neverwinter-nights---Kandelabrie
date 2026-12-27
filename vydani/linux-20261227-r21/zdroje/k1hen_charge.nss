void main()
{
    object pc = OBJECT_SELF;
    int amount = GetLocalInt(pc, "k1hen_charge_gold");
    DeleteLocalInt(pc, "k1hen_charge_gold");
    if (GetIsPC(pc) && amount > 0) TakeGoldFromCreature(amount, pc, TRUE);
}

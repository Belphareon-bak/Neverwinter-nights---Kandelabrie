void main()
{
    object pc=GetEnteringObject();
    if (GetIsPC(pc)) PrintString("EREBOR|AREA|"+GetResRef(OBJECT_SELF));
}

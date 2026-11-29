void main()
{
    object pc = GetExitingObject();
    if (GetIsPC(pc))
    {
        SetCameraFlags(pc);
        SetCameraHeight(pc);
    }
    ExecuteScript("autocleaner", OBJECT_SELF);
}

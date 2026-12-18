void main()
{
    object pc = GetExitingObject();
    if (GetIsPC(pc))
    {
        SetCameraFlags(pc);
        SetCameraHeight(pc);
        DeleteLocalInt(pc, "inrestzone");
    }
    ExecuteScript("hvd_exit", OBJECT_SELF);
}

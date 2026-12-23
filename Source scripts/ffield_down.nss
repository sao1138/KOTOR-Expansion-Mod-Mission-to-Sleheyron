void main()
{
    object oDoor = GetObjectByTag("ar_ffield");
    SetLocked(oDoor,FALSE);
    AssignCommand(oDoor,ActionOpenDoor(oDoor));
}

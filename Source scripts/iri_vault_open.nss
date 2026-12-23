void main()
{
    object oDoor = GetObjectByTag("Slemf3Dor00");
    SetLocked(oDoor,FALSE);
    AssignCommand(oDoor,ActionOpenDoor(oDoor));
}

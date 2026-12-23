void main()
{
    object oDoor = GetObjectByTag("Slem49Dor04");
    SetLocked(oDoor,FALSE);
    AssignCommand(oDoor,ActionOpenDoor(oDoor));
}

void main()
{
    object oDoor = GetObjectByTag("Slem21Dor17");
    SetLocked(oDoor,FALSE);
    AssignCommand(oDoor,ActionOpenDoor(oDoor));
}

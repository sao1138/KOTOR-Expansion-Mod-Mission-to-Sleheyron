void main()
{
    object oDoor = GetObjectByTag("Slem23Dor05");
    SetLocked(oDoor, FALSE);
    AssignCommand(oDoor, ActionOpenDoor(oDoor));
}

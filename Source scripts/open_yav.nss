void main()
{
    object oDoor = GetObjectByTag("yav50_airlock");
    object oDoor2 = GetObjectByTag("yavindoor1");
    object oDoor3 = GetObjectByTag("yavindoor2");
    object oDoor4 = GetObjectByTag("yavinarea");
    object oHgrDoor = GetObjectByTag("wk_yavhgr_door01");

    SetLocked(oDoor, FALSE);
    AssignCommand(oDoor, ActionOpenDoor(oDoor));
    AssignCommand(oDoor2, ActionOpenDoor(oDoor2));
    AssignCommand(oDoor3, ActionOpenDoor(oDoor3));
    if (GetIsObjectValid(oHgrDoor))
    {
        AssignCommand(oDoor4, ActionOpenDoor(oDoor4));
    }
}

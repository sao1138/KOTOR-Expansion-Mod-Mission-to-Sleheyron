void OpenForcefield(string sTag)
{
    object oDoor = GetObjectByTag(sTag);
    if (GetIsObjectValid(oDoor))
    {
        SetLocked(oDoor, FALSE);
        DelayCommand(0.1, AssignCommand(oDoor, ActionOpenDoor(oDoor)));
    }
}

void main()
{
    OpenForcefield("sw_door_ffielda");
    OpenForcefield("sw_door_ffieldb");
    OpenForcefield("sw_door_ffieldc");
    OpenForcefield("sw_door_ffieldd");
    OpenForcefield("sw_door_ffielde");
    OpenForcefield("sw_door_ffieldf");
    OpenForcefield("sw_door_ffieldg");
    OpenForcefield("sw_door_ffieldh");
    OpenForcefield("sw_door_ffieldz");
}

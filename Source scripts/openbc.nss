void ToggleDoors(string sDoorTag1, string sDoorTag2)
{
    object oDoor1 = GetObjectByTag(sDoorTag1);
    object oDoor2 = GetObjectByTag(sDoorTag2);

    if (GetIsOpen(oDoor1))
    {
        AssignCommand(oDoor1, ActionCloseDoor(oDoor1));
    }
    else
    {
        SetLocked(oDoor1, FALSE);
        DelayCommand(0.1, AssignCommand(oDoor1, ActionOpenDoor(oDoor1)));
    }

    if (GetIsOpen(oDoor2))
    {
        AssignCommand(oDoor2, ActionCloseDoor(oDoor2));
    }
    else
    {
        SetLocked(oDoor2, FALSE);
        DelayCommand(0.1, AssignCommand(oDoor2, ActionOpenDoor(oDoor2)));
    }
}

void main()
{
    string sDoor1Tag = "sw_door_ffieldb"; // Replace with the first door's tag
    string sDoor2Tag = "sw_door_ffieldc"; // Replace with the second door's tag
    ToggleDoors(sDoor1Tag, sDoor2Tag);
}
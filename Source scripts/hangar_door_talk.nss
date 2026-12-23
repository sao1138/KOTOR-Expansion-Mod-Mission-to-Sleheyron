void StartFSConversation(object oPC, object oDoor)
{
    if (!GetIsInConversation(oDoor))
    {
        AssignCommand(oPC, ActionStartConversation(oDoor, "hangar_door", FALSE, FALSE));
    }
}

void main()
{
    object oPC = GetFirstPC();
    object oDoor = GetObjectByTag("Slemf1Dor01");

    if (GetIsObjectValid(oPC) && GetIsObjectValid(oDoor))
    {
        StartFSConversation(oPC, oDoor);
    }
}
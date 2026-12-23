void StartFSConversation(object oPC, object oDoor)
{
    if (!GetIsInConversation(oDoor))
    {
        AssignCommand(oPC, ActionStartConversation(oDoor, "stuck_door", FALSE, FALSE));
    }
}

void main()
{
    object oPC = GetFirstPC();
    object oDoor = GetObjectByTag("Slem21Dor04");

    if (GetIsObjectValid(oPC) && GetIsObjectValid(oDoor))
    {
        StartFSConversation(oPC, oDoor);
    }
}
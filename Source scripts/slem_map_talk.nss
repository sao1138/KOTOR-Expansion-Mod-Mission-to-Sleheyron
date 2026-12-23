void StartFSConversation(object oPC, object oDoor)
{
    if (!GetIsInConversation(oDoor))
    {
        AssignCommand(oPC, ActionStartConversation(oDoor, "broken_map", FALSE, FALSE));
    }
}

void main()
{
    object oPC = GetFirstPC();
    object oDoor = GetObjectByTag("slem_star_map");

    if (GetIsObjectValid(oPC) && GetIsObjectValid(oDoor))
    {
        StartFSConversation(oPC, oDoor);
    }
}
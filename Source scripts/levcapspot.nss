void main()
{
    object oPC = GetFirstPC();
    object oSlem = GetObjectByTag("levcap");

    if (GetIsObjectValid(oPC) && GetIsObjectValid(oSlem))
    {
        AssignCommand(oPC, ActionStartConversation(oSlem, "levcaptalk", FALSE, FALSE));
    }
}
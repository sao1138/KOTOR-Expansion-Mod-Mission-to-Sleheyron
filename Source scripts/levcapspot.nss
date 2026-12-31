void main()
{
    object oPC = GetFirstPC();
    object oSlem = GetObjectByTag("levcap");

    if (GetIsObjectValid(oPC) && GetIsObjectValid(oSlem) && !GetLocalBoolean(oSlem, 10))
    {
        SetLocalBoolean(oSlem, 10, TRUE);
        AssignCommand(oPC, ActionStartConversation(oSlem, "levcaptalk", FALSE, FALSE));
    }
}

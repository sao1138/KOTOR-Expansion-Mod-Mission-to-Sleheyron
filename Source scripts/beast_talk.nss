void main()
{
    object oPC = GetFirstPC();
    object oSlem = GetObjectByTag("bowman");

    if (GetIsObjectValid(oPC) && GetIsObjectValid(oSlem))
    {
        AssignCommand(oPC, ActionStartConversation(oSlem, "the_beast", FALSE, FALSE));
    }
}
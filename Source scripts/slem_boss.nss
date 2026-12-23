void main()
{
    object oPC = GetFirstPC();
    object oSlem = GetObjectByTag("forceslayer");

    if (GetIsObjectValid(oPC) && GetIsObjectValid(oSlem))
    {
        AssignCommand(oPC, ActionStartConversation(oSlem, "fs_fight", FALSE, FALSE));
    }
}

void main()
{
    object oPC = GetFirstPC();
    object oSlem = GetObjectByTag("slemf_bogga");

    if (GetIsObjectValid(oPC) && GetIsObjectValid(oSlem))
    {
        DelayCommand(0.1f, AssignCommand(oPC, ActionStartConversation(oSlem, "vogga_jail", FALSE, FALSE)));
    }
}
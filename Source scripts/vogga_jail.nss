void main()
{
    SetPartyLeader(NPC_PLAYER);
    object oPC = GetPartyMemberByIndex(0);
    object oSlem = GetObjectByTag("slemf_bogga");

    if (GetIsObjectValid(oPC) && GetIsObjectValid(oSlem))
    {
        DelayCommand(0.1f, AssignCommand(oPC, ActionStartConversation(oSlem, "vogga_jail", FALSE, FALSE)));
    }
}

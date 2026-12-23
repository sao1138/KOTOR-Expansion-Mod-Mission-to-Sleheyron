void main()
{
    object oPC = GetFirstPC();
    object oSlem = GetObjectByTag("comm");

    if (GetIsObjectValid(oPC) && GetIsObjectValid(oSlem))
    {
        DelayCommand(0.1f, AssignCommand(oPC, ActionStartConversation(oSlem, "slesh_cm", FALSE, FALSE)));
    }
}
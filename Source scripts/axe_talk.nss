void StartJaraConversation(object oPC, object oAxe)
{
    if (!GetIsInConversation(oAxe))
    {
        AssignCommand(oPC, ActionStartConversation(oAxe, "lab_iridorians", FALSE, FALSE));
    }
}

void main()
{
    object oPC = GetFirstPC();
    object oAxe = GetObjectByTag("axe_labs");

    if (GetIsObjectValid(oPC) && GetIsObjectValid(oAxe))
    {
        DelayCommand(0.1f, StartJaraConversation(oPC, oAxe));
    }
}
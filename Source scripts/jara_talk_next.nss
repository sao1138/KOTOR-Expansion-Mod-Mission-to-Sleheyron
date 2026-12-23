void StartJaraConversation(object oPC, object oJara)
{
    if (!GetIsInConversation(oJara))
    {
        AssignCommand(oPC, ActionStartConversation(oJara, "k_jara_dialog", FALSE, FALSE));
    }
}

void main()
{
    object oPC = GetFirstPC();
    object oJara = GetObjectByTag("g_jara");

    if (GetIsObjectValid(oPC) && GetIsObjectValid(oJara))
    {
        DelayCommand(4.0f, StartJaraConversation(oPC, oJara));
    }
}
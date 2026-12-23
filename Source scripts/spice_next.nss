void StartJaraConversation(object oPC, object oJara)
{
    if (!GetIsInConversation(oJara))
    {
        AssignCommand(oPC, ActionStartConversation(oJara, "spice_talk", FALSE, FALSE));
    }
}

void main()
{
    object oPC = GetFirstPC();
    object oJara = GetObjectByTag("slemsithcomm01");

    if (GetIsObjectValid(oPC) && GetIsObjectValid(oJara))
    {
        DelayCommand(4.0f, StartJaraConversation(oPC, oJara));
    }
}
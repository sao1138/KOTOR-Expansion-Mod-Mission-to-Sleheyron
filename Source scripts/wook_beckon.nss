void StartJaraConversation(object oPC, object oJara)
{
    if (!GetIsInConversation(oJara))
    {
        AssignCommand(oPC, ActionStartConversation(oJara, "wook_beckon", FALSE, FALSE));
    }
}

void main()
{
    object oPC = GetFirstPC();
    object oJara = GetObjectByTag("slem_wook");
        int nJournalEntry = GetJournalEntry("ww_slequest");
    

    if (GetIsObjectValid(oPC) && GetIsObjectValid(oJara) && (nJournalEntry < 1))
    {
        DelayCommand(6.0f, StartJaraConversation(oPC, oJara));
    }
}
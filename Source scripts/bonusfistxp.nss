void main()
{
    int nJournalEntry = GetJournalEntry("bh_slequest");
    object oPC = GetFirstPC();

    if (nJournalEntry == 50)
    {
        GiveXPToCreature(oPC, 2000);
    }

    if (GetPartyMemberCount() == 1)
    {
        AssignCommand(oPC, DelayCommand(1.5, ShowPartySelectionGUI()));
    }
}

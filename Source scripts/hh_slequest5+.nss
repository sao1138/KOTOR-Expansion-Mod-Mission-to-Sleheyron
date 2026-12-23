int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("hh_slequest");
        if (nJournalEntry >= 5) return TRUE;
    return FALSE;
}
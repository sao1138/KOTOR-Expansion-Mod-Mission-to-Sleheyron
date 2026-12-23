int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("hh_slequest");
        if (nJournalEntry == 2) return TRUE;
    return FALSE;
}
int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("hh_slequest");
        if (nJournalEntry == 1) return TRUE;
    return FALSE;
}
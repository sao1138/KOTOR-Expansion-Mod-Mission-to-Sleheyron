int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("hh_slequest");
        if (nJournalEntry == 4) return TRUE;
    return FALSE;
}
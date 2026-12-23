int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("hh_slequest");
        if (nJournalEntry == 3) return TRUE;
    return FALSE;
}
int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("bh_slequest");
    if (nJournalEntry == 2) return TRUE;
    return FALSE;
}
int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("bh_slequest");
    if (nJournalEntry == 3) return TRUE;
    return FALSE;
}
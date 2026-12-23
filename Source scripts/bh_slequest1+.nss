int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("bh_slequest");
    if (nJournalEntry >= 1) return TRUE;
    return FALSE;
}
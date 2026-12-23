int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("ww_slequest");
    if (nJournalEntry == 1) return TRUE;
    return FALSE;
}
int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("ww_slequest");
    if (nJournalEntry == 2) return TRUE;
    return FALSE;
}
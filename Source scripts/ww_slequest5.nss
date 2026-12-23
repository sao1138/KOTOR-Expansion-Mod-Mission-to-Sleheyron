int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("ww_slequest");
    if (nJournalEntry == 5) return TRUE;
    return FALSE;
}
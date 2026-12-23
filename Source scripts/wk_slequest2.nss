int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("wk_slequest");
    if (nJournalEntry == 2) return TRUE;
    return FALSE;
}
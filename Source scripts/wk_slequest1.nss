int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("wk_slequest");
    if (nJournalEntry == 1) return TRUE;
    return FALSE;
}
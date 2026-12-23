int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("wk_slequest");
    if (nJournalEntry == 4) return TRUE;
    return FALSE;
}
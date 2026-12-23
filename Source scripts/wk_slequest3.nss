int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("wk_slequest");
    if (nJournalEntry == 3) return TRUE;
    return FALSE;
}
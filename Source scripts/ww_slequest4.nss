int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("ww_slequest");
    if (nJournalEntry == 4) return TRUE;
    return FALSE;
}
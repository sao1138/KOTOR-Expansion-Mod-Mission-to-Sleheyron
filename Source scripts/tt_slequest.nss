int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("tt_slequest");
    if (nJournalEntry == 1) return TRUE;
    return FALSE;
}
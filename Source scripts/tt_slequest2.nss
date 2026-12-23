int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("tt_slequest");
    if (nJournalEntry == 2) return TRUE;
    return FALSE;
}
int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("tt_slequest");
    if (nJournalEntry == 4) return TRUE;
    return FALSE;
}
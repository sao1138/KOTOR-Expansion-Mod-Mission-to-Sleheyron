int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("tt_slequest");
    if (nJournalEntry == 3) return TRUE;
    return FALSE;
}
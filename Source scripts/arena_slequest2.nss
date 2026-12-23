int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("arena_slequest");
    if (nJournalEntry == 2) return TRUE;
    return FALSE;
}
int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("arena_slequest");
    if (nJournalEntry == 3) return TRUE;
    return FALSE;
}
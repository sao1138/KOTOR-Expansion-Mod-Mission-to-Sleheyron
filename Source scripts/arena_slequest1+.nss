int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("arena_slequest");
    if (nJournalEntry >= 1) return TRUE;
    return FALSE;
}
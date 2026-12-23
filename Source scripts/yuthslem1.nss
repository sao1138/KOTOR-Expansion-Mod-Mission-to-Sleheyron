int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("yuthslem");
    if (nJournalEntry == 1) return TRUE;
    return FALSE;
}
int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("slequest");
    if (nJournalEntry == 32) return TRUE;
    return FALSE;
}
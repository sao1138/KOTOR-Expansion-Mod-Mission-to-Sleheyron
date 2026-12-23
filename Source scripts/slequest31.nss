int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("slequest");
    if (nJournalEntry == 31) return TRUE;
    return FALSE;
}
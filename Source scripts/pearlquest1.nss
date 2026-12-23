int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("pearlquest");
    if (nJournalEntry == 1) return TRUE;
    return FALSE;
}
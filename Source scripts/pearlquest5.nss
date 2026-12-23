int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("pearlquest");
    if (nJournalEntry == 5) return TRUE;
    return FALSE;
}
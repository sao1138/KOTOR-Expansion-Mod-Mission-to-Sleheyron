int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("pearlquest");
    if (nJournalEntry == 10) return TRUE;
    return FALSE;
}
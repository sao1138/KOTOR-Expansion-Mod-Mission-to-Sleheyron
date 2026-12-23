int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("pearlquest");
    if (nJournalEntry == 15) return TRUE;
    return FALSE;
}
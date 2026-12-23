int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("slequest");
    if (nJournalEntry == 35) return TRUE;
    return FALSE;
}
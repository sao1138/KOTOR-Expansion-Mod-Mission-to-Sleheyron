int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("slequest");
    if (nJournalEntry == 45) return TRUE;
    return FALSE;
}
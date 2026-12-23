int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("slequest");
    if (nJournalEntry == 65) return TRUE;
    return FALSE;
}
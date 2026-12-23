int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("slequest");
    if (nJournalEntry >= 30) return TRUE;
    return FALSE;
}
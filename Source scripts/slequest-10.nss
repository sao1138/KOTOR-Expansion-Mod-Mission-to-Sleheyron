int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("slequest");
    if (nJournalEntry <= 10) return TRUE;
    return FALSE;
}
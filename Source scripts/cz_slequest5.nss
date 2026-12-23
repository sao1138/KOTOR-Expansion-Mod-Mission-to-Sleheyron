int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("cz_slequest");
    if (nJournalEntry == 5) return TRUE;
    return FALSE;
}
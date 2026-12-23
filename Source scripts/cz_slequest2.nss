int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("cz_slequest");
    if (nJournalEntry == 2) return TRUE;
    return FALSE;
}
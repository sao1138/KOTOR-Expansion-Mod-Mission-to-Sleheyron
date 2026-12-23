int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("cz_slequest");
    if (nJournalEntry == 1) return TRUE;
    return FALSE;
}
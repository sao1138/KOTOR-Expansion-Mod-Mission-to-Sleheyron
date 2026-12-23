int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("cz_slequest");
    if (nJournalEntry == 4) return TRUE;
    return FALSE;
}
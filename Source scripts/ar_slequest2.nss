int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("ar_slequest");
    if (nJournalEntry == 2) return TRUE;
    return FALSE;
}
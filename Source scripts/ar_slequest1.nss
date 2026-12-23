int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("ar_slequest");
    if (nJournalEntry == 1) return TRUE;
    return FALSE;
}
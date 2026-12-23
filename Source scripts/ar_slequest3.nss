int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("ar_slequest");
    if (nJournalEntry == 3) return TRUE;
    return FALSE;
}
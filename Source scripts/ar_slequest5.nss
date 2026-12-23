int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("ar_slequest");
        if (nJournalEntry == 5) return TRUE;
    return FALSE;
}
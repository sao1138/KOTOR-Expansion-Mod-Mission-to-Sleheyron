int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("ar_slequest");
        if (nJournalEntry == 6) return TRUE;
    return FALSE;
}
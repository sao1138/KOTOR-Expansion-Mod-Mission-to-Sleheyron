int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("ar_slequest");
        if (nJournalEntry == 8) return TRUE;
    return FALSE;
}
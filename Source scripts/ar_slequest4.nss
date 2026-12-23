int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("ar_slequest");
        if (nJournalEntry == 4) return TRUE;
    return FALSE;
}
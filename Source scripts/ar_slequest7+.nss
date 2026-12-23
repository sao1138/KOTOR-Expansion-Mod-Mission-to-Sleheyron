int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("ar_slequest");
        if (nJournalEntry >= 7) return TRUE;
    return FALSE;
}
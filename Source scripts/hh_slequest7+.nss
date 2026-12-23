int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("hh_slequest");
        if (nJournalEntry >= 7) return TRUE;
    return FALSE;
}
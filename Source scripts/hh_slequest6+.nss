int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("hh_slequest");
        if (nJournalEntry >= 6) return TRUE;
    return FALSE;
}
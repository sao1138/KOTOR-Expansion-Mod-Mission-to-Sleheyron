int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("rs_slequest");
    if (nJournalEntry == 2) return TRUE;
    return FALSE;
}
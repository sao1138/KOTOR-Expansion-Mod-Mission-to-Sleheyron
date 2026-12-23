int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("sv_slequest");
    if (nJournalEntry == 2) return TRUE;
    return FALSE;
}
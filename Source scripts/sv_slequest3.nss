int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("sv_slequest");
    if (nJournalEntry == 3) return TRUE;
    return FALSE;
}
int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("cz_protocol");
    if (nJournalEntry == 1) return TRUE;
    return FALSE;
}
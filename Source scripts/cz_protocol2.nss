int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("cz_protocol");
    if (nJournalEntry == 2) return TRUE;
    return FALSE;
}
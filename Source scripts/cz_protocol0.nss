int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("cz_protocol");
    if (nJournalEntry == 0) return TRUE;
    return FALSE;
}
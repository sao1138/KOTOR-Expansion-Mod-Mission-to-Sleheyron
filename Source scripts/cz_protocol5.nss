int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("cz_protocol");
    if (nJournalEntry == 5) return TRUE;
    return FALSE;
}
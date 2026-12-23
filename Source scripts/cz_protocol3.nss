int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("cz_protocol");
    if (nJournalEntry == 3) return TRUE;
    return FALSE;
}
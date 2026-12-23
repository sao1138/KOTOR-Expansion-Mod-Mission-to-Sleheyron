int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("vima");
    if (nJournalEntry == 2) return TRUE;
    return FALSE;
}
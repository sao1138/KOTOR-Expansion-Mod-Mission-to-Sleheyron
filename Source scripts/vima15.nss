int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("vima");
    if (nJournalEntry == 15) return TRUE;
    return FALSE;
}
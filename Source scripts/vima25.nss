int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("vima");
    if (nJournalEntry == 25) return TRUE;
    return FALSE;
}
int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("vima");
    if (nJournalEntry == 4) return TRUE;
    return FALSE;
}
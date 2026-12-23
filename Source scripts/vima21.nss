int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("vima");
    if (nJournalEntry == 21) return TRUE;
    return FALSE;
}
int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("kas22_starmap");
    if (nJournalEntry >= 20) return TRUE;
    return FALSE;
}
int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("kor35_waysith");
    if (nJournalEntry == 50) return TRUE;
    return FALSE;
}
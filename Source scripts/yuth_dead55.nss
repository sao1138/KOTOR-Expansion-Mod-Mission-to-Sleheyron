int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("kor35_waysith");
    if (nJournalEntry == 55) return TRUE;
    return FALSE;
}
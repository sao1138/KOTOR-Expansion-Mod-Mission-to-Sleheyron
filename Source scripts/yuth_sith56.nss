int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("kor35_waysith");
    if (nJournalEntry == 56) return TRUE;
    return FALSE;
}
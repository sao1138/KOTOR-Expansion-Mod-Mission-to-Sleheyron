int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("kor35_waysith");
    if (nJournalEntry == 61) return TRUE;
    return FALSE;
}
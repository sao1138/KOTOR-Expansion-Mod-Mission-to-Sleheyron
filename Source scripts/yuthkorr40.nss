int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("kor35_waysith");
    if (nJournalEntry <= 40) return TRUE;
    return FALSE;
}
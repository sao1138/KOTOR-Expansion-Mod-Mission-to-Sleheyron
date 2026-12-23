int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("ef2");
    if (nJournalEntry <= 30) return TRUE;
    return FALSE;
}
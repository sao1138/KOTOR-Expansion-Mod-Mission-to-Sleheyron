int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("ef2");
    if (nJournalEntry <= 20) return TRUE;
    return FALSE;
}
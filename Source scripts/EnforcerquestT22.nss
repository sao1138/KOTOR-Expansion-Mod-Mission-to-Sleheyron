int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("Enforcer");
    if (nJournalEntry == 0) return TRUE;
    return FALSE;
}
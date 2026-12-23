int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("Enforcer");
    if (nJournalEntry == 60) return TRUE;
    return FALSE;
}
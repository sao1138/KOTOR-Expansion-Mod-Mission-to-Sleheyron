int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("Enforcer");
    if (nJournalEntry == 80) return TRUE;
    return FALSE;
}
int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("Enforcer");
    if (nJournalEntry <= 5) return TRUE;
    return FALSE;
}
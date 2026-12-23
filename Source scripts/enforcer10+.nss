int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("Enforcer");
    if (nJournalEntry >= 10) return TRUE;
    return FALSE;
}
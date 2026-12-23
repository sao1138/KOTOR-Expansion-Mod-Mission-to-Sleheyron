int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("Enforcer");
    if (nJournalEntry >= 10 && nJournalEntry <= 30) return TRUE;
    return FALSE;
}

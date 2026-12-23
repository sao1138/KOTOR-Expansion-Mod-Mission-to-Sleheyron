int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("Enforcer");
    if (nJournalEntry >= 20 && nJournalEntry <= 30) return TRUE;
    return FALSE;
}

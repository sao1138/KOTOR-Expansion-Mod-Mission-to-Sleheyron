int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("Geno_vanessus");
    if (nJournalEntry == 2) return TRUE;
    return FALSE;
}
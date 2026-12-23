int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("Geno_vanessus");
    if (nJournalEntry == 1) return TRUE;
    return FALSE;
}
int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("Geno_vanessus");
    if (nJournalEntry == 0) return TRUE;
    return FALSE;
}
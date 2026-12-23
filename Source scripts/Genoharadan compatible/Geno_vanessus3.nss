int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("Geno_vanessus");
    if (nJournalEntry == 3) return TRUE;
    return FALSE;
}
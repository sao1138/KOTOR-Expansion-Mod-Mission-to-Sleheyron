int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("Geno_vanessus");
    if (nJournalEntry == 99) return TRUE;
    return FALSE;
}
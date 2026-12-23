int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("vima");
    if ( (nJournalEntry == 20) || (nJournalEntry == 21) ) return TRUE;
    return FALSE;
}
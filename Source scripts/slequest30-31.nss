int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("slequest");
    if ( (nJournalEntry == 30) || (nJournalEntry == 31) ) return TRUE;
    return FALSE;
}
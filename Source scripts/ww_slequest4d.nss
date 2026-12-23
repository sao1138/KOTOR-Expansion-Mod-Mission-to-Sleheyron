int StartingConditional()
{
    
    object oFS = GetObjectByTag("slemsithcomm02");
    int nJournalEntry = GetJournalEntry("ww_slequest");
    if ( (nJournalEntry == 4) && ( GetIsDead(oFS) ) ) return TRUE;
    return FALSE;
}
int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("k_swg_bastilatalk");
     int iGender = GetGender(GetFirstPC());
    if (( (nJournalEntry == 70) || (nJournalEntry == 65) ) && (iGender == GENDER_MALE) ) return TRUE;
    return FALSE;
}
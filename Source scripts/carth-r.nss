int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("k_swg_carthtalk");
     int iGender = GetGender(GetFirstPC());
    if ( ( (nJournalEntry == 75) || (nJournalEntry == 65) ) && (iGender == GENDER_FEMALE) ) return TRUE;
    return FALSE;
}


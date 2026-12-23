int StartingConditional() {
    
    
     int nJournalEntry = GetJournalEntry("vima");
    
	if ( (GetGlobalNumber("K_SWG_BASTILA") >= 13) && (GetGender(GetPCSpeaker()) == 0) && (nJournalEntry != 55) )	return TRUE;
}

int StartingConditional() {
	
    // == 2);
        int nJournalEntry = GetJournalEntry("slequest");
    
    	int nGlobal = (GetGlobalNumber("Lev_Escape"));
    

    
	
	        if ( (nJournalEntry >= 70) && (nGlobal == 2) ) return TRUE;
  		  return FALSE;
}

int StartingConditional() {
        int nJournalEntry = GetJournalEntry("Geno_vanessus");
    
	if
    ((GetJournalEntry("Geno_Vorn") == 99) && 
     ( (GetJournalEntry("Geno_Rulan") == 99) || (GetJournalEntry("Geno_Rulan") == 80) )  && 
    (GetJournalEntry("Geno_Ithorak") == 99)&& 
    (nJournalEntry == 99) ) 
    
    {
        return TRUE;
}
}

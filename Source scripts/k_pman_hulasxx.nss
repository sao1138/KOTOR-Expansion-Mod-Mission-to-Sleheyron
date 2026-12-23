int StartingConditional() {
        int nJournalEntry = GetJournalEntry("Geno_vanessus");
    
	int int1 = ( ((GetGlobalNumber("K_Geno_Vorn") == 99) && (GetGlobalNumber("K_Geno_Rulan") == 99)) && (GetGlobalNumber("K_Geno_Ithorak") == 99) && (nJournalEntry == 99) );
	return int1;
}

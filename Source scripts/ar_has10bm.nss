int StartingConditional() {
	
    
    
    
    
    object oPC = GetFirstPC();
    
    // Put your item's TAG here
    string sTag = "ar_bloodmoney"; 
    
    // Put your item's ResRef (UTI filename) here
    string sResRef = "ar_bloodmoney"; 
    
    object oItem = GetItemPossessedBy(oPC, sTag);
    
   
        int nStackSize = GetItemStackSize(oItem);
    
    int int1 = (nStackSize >= 10);
	return int1;
}

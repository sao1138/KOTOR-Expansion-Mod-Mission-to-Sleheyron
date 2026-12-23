void main()
{
    object oPC = GetFirstPC();
    
    // Put your item's TAG here
    string sTag = "ar_bloodmoney"; 
    
    // Put your item's ResRef (UTI filename) here
    string sResRef = "ar_bloodmoney"; 
    
    object oItem = GetItemPossessedBy(oPC, sTag);
    
   
        int nStackSize = GetItemStackSize(oItem);
    
    int NewStack = GetItemStackSize(oItem) - 10;
        
        // Delete the original stack completely
         //  if (nStackSize == 0 ) 
      //DestroyObject(oItem);
        
           
        // If the player had more than 5, spawn a new stack with the remainder
       // if (nStackSize > 5)
   
       // {
       if (nStackSize > 10) (SetItemStackSize(oItem, NewStack));
        if (nStackSize == 10) (DestroyObject(GetObjectByTag("ar_bloodmoney")));
            //CreateItemOnObject(sResRef, oPC, NewStack);
        
  //  }
}
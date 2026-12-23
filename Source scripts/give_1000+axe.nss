void main() 
	
	
		{
			GiveGoldToCreature(GetPCSpeaker(), 1000);
    
    object oPC = GetFirstPC();
    string sItemResRef = "bodyguard_waraxe"; // Replace with the ResRef of the item

    CreateItemOnObject(sItemResRef, oPC, 1); 
		}
	
	


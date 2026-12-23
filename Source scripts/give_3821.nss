void main()
{
    object oPC = GetFirstPC();
    string sItemResRef = "3821"; // Replace with the ResRef of the item
	object datapad = GetItemPossessedBy(oPC, "3821");
    
    
   if (!GetIsObjectValid(datapad)) CreateItemOnObject(sItemResRef, oPC, 1); 
}
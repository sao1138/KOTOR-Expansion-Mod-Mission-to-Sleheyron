void main()
{
    object oPC = GetFirstPC();
    string sItemResRef = "g_i_medeqpmnt10"; // Replace with the ResRef of the item

    CreateItemOnObject(sItemResRef, oPC, 3); // Give 3 of the item
   
    
}
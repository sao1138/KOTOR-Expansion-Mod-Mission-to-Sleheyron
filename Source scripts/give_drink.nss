void main()
{
    object oPC = GetFirstPC();
    string sItemResRef = "drink1"; // Replace with the ResRef of the item

    CreateItemOnObject(sItemResRef, oPC, 1); // Give 3 of the item
 TakeGoldFromCreature(5, oPC);
    }
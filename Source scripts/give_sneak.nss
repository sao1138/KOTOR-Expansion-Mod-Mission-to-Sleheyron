void main()
{
    object oPC = GetFirstPC();
    string sItemResRef = "sneak_gloves"; // Replace with the ResRef of the item

    CreateItemOnObject(sItemResRef, oPC, 1); // Give 3 of the item
}
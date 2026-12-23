void main()
{
    object oPC = GetFirstPC();
    string sItemResRef = "iri_gear"; // Replace with the ResRef of the item

    CreateItemOnObject(sItemResRef, oPC, 1); // Give 3 of the item
}
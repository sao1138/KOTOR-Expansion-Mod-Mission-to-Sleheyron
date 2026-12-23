int StartingConditional()
{
    object oPC = GetPCSpeaker(); // Get the player character speaking

    object oArmor = GetItemInSlot(INVENTORY_SLOT_BODY, oPC);

    if (GetIsObjectValid(oArmor) && GetTag(oArmor) == "iri_gear")
    {
        return TRUE; // Player has "iri_gear" equipped in the armor slot
    }
    else
    {
        return FALSE; // Player does not have "iri_gear" equipped in the armor slot
    }
}
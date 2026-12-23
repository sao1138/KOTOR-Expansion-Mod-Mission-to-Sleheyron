int StartingConditional()
{
    object oPC = GetPCSpeaker(); // Get the player character speaking (if triggered by dialogue)
                                 // If triggered by a different event, you might need to use GetFirstPC() or another method to get the player object.

    object oDebt1 = GetItemPossessedBy(oPC, "debt1");
    object oDebt2 = GetItemPossessedBy(oPC, "debt2");

    if (GetIsObjectValid(oDebt1) && GetIsObjectValid(oDebt2))
    {
        return TRUE; // Player has both items
    }
    else
    {
        return FALSE; // Player does not have both items
    }
}
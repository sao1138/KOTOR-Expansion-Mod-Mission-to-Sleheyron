int StartingConditional()
{
    object oPC = GetPCSpeaker(); // Get the player character speaking

    object oPearl1 = GetItemPossessedBy(oPC, "pearl_1");
    object oPearl2 = GetItemPossessedBy(oPC, "pearl_2");
    object oPearl3 = GetItemPossessedBy(oPC, "pearl_3");
    object oPearl4 = GetItemPossessedBy(oPC, "pearl_4");
    object oPearl5 = GetItemPossessedBy(oPC, "pearl_5");
    int nJournalEntry = GetJournalEntry("pearlquest");
    
    if (GetIsObjectValid(oPearl1) &&
        GetIsObjectValid(oPearl2) &&
        GetIsObjectValid(oPearl3) &&
        GetIsObjectValid(oPearl4) &&
        GetIsObjectValid(oPearl5) &&
        (nJournalEntry >= 5) )
    {
        return TRUE; // Player has all five pearl items
    }
    else
    {
        return FALSE; // Player does not have all five pearl items
    }
}
int StartingConditional()
{
    object oPC = GetPCSpeaker(); // Get the player character speaking

    
    object oPearl4 = GetItemPossessedBy(oPC, "pearl_4");
   

    if (GetIsObjectValid(oPearl4) )
        
    {
        return TRUE; // Player has all five pearl items
    }
    else
    {
        return FALSE; // Player does not have all five pearl items
    }
}
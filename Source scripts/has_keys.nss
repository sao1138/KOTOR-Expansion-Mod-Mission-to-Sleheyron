int StartingConditional()
{
    object oPC = GetPCSpeaker(); // Get the player character speaking

    object oPearl1 = GetItemPossessedBy(oPC, "treasure_1");
    object oPearl2 = GetItemPossessedBy(oPC, "treasure_2");
    object oPearl3 = GetItemPossessedBy(oPC, "treasure_3");
    object oPearl4 = GetItemPossessedBy(oPC, "treasure_4");
  object oDoor = GetObjectByTag("Slemf3Dor00");

    if (GetIsObjectValid(oPearl1) && GetIsObjectValid(oPearl2) && GetIsObjectValid(oPearl3) && GetIsObjectValid(oPearl4)  )
    {
            AssignCommand(oDoor,ActionOpenDoor(oDoor));
        return TRUE; // Player has both items
       
    }
    else
    {
        return FALSE; // Player does not have both items
    }
}
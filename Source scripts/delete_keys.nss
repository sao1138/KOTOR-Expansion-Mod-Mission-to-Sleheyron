void main()
{
    object oPC = GetPCSpeaker(); // Get the player character speaking

    object oPearl1 = GetItemPossessedBy(oPC, "treasure_1");
    object oPearl2 = GetItemPossessedBy(oPC, "treasure_2");
    object oPearl3 = GetItemPossessedBy(oPC, "treasure_3");
    object oPearl4 = GetItemPossessedBy(oPC, "treasure_4");
  
     DestroyObject(oPearl1, 0.0, 0, 0.0);
    DestroyObject(oPearl2, 0.0, 0, 0.0);
    DestroyObject(oPearl3, 0.0, 0, 0.0);
    DestroyObject(oPearl4, 0.0, 0, 0.0);
        
        AddJournalQuestEntry("bh_slequest", 3, 0);
}
int StartingConditional()
{
    object oPC = GetPCSpeaker(); // Get the player character speaking

    object oDebt1 = GetItemPossessedBy(oPC, "debt1");
    object oDebt2 = GetItemPossessedBy(oPC, "debt2");

    int hasDebt1 = GetIsObjectValid(oDebt1);
    int hasDebt2 = GetIsObjectValid(oDebt2);

    if ((hasDebt1 == TRUE && hasDebt2 == FALSE) || (hasDebt1 == FALSE && hasDebt2 == TRUE))
    {
        return TRUE; // Player has either debt1 or debt2, but not both
    }

    return FALSE; // Player has neither or both
}

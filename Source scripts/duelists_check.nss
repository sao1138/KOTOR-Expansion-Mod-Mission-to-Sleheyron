

int StartingConditional()
{
    object oBloodaxe = GetObjectByTag("bloodaxe_duel1");
    object oBowman = GetObjectByTag("bowman_duel1");

    if (GetIsObjectValid(oBloodaxe) && GetIsObjectValid(oBowman))
    {
        return TRUE; // Both bloodaxe_duel1 and bowman_duel1 are valid (exist)
    }
    else
    {
        return FALSE; // At least one of them is not valid (doesn't exist)
    }
}
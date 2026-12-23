int StartingConditional()
{
    object oPC = GetPCSpeaker();
    object oDebt1 = GetItemPossessedBy(oPC, "debt1");
    int bHasNoDebt1 = !GetIsObjectValid(oDebt1);

    int nJournalEntry = GetJournalEntry("hh_slequest");
    int bJournalAtStage3 = (nJournalEntry == 3);

    if (bHasNoDebt1 && bJournalAtStage3)
    {
        return TRUE;
    }
    else
    {
        return FALSE;
    }
}
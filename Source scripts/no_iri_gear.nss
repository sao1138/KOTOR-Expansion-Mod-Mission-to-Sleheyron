int StartingConditional()
{
    // First script logic
    int nValid = !GetIsObjectValid(GetItemPossessedBy(GetPCSpeaker(), "iri_gear"));

    // Second script logic
    int nJournalEntry = GetJournalEntry("ww_slequest");
    int nJournalCondition = (nJournalEntry == 2);

    // Combine the conditions using logical AND
    if (nValid && nJournalCondition)
    {
        return TRUE;
    }

    return FALSE;
}
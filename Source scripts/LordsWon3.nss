int StartingConditional()
{
    // Script 1 variables
    int int1 = ((GetGlobalBoolean("G_Paz_JustPlayed") == 1) && (GetLastPazaakResult() == 1));

    // Script 2 variables
    int nJournalEntry = GetJournalEntry("pl_slequest");
    int int2 = (nJournalEntry == 3);

    // Combined Logic
    if (int1 && int2)
    {
        AddJournalQuestEntry("k_pazaak", 99, 0);
        SetGlobalBoolean("G_Paz_JustPlayed", 0);
        AddJournalQuestEntry("pl_slequest", 4, 0);
        return TRUE;
    }

    return FALSE;
}

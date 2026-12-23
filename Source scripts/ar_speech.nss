void main()
{
    object oNPC = GetObjectByTag("boggaarena");
    object oPC = GetFirstPC();

    // Use GetGlobalNumber for KOTOR 1 quest tracking
    int nJournalEntry = GetJournalEntry("arena_slequest");

    if (!GetLoadFromSaveGame())
    {
        SetGlobalNumber("SLEM_WAVE", 0);
    }

    // Fixed syntax: if (condition) action;
    if (nJournalEntry == 1)
    {
        AssignCommand(oPC, ActionStartConversation(oNPC, "ar_welcome", FALSE, 0));
    }
}

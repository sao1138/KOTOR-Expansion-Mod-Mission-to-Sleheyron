void main()
{
    // Get the NPC object
    object oNPC = GetObjectByTag("slemsithcomm02");

    // Get the player object
    object oPC = GetFirstPC();

    // Start the conversation
    int nJournalEntry = GetJournalEntry("ar_slequest");
    if (nJournalEntry <= 1) AssignCommand(oPC, ActionStartConversation(oNPC));
}
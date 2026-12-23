void main()
{
    // Get the NPC object
    object oNPC = GetObjectByTag("bowman_rodo");

    // Get the player object
    object oPC = GetFirstPC();

    // Start the conversation
    AssignCommand(oPC, ActionStartConversation(oNPC));
}
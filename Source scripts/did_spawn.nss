#include "k_inc_utility"

void main()
{
    
            location lSpawn1 = Location(Vector(2.9, -9.023, 0.0), 81.77);
         int nJournalEntry = GetJournalEntry("Enforcer");
    object oDid = GetObjectByTag("did"); 
    
    // Get the NPC object
    object oNPC = GetObjectByTag("g_scarred");

    // Get the player object
    object oPC = GetFirstPC();

    // Start the conversation
    AssignCommand(oPC, ActionStartConversation(oNPC));
    
  if ((nJournalEntry >= 1) && (!GetLoadFromSaveGame() && (!GetIsObjectValid(oDid) ) ) ) UT_CreateObject(OBJECT_TYPE_PLACEABLE, "did", lSpawn1);
    
    
}

#include "k_inc_utility"

void StartFSConversation(object oPC, object oFS)
{
    if (!GetIsInConversation(oFS))
    {
        AssignCommand(oPC, ActionStartConversation(oFS, "cz_survivor", FALSE, FALSE));
    }
}

void main()
{
    object oPC = GetFirstPC();
    object oFS = GetObjectByTag("cz_surv");

    if (GetIsObjectValid(oPC) && GetIsObjectValid(oFS))
    {
        StartFSConversation(oPC, oFS);
    }

    string sNPCTagToCheck = "slem_wook"; // Replace with the actual RESREF. Not the tag!
    object oExistingNPC = GetObjectByTag(sNPCTagToCheck);
    location lSpawn = Location(Vector(-153.822, 63.42037, 0.0289), -228.652223);
    int nJournalEntry = GetJournalEntry("wk_slequest");
    
   if ( (!GetIsObjectValid(oExistingNPC)) && (nJournalEntry == 2) )
    {
        object oPC = GetFirstPC();
    
       
        UT_CreateObject(OBJECT_TYPE_CREATURE, "slem_wook", lSpawn); //note the resref is repeated as a string.
    }
}
    
    
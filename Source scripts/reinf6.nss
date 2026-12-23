#include "k_inc_utility"

void main() {
    
    location lSpawn = Location(Vector(-138.0, -95.51, 2.43), 0.0);
     int nJournalEntry1 = GetJournalEntry("qs_slequest");
  
    string sNPCTagToCheck1 = "spectre1f"; 
  
     object oExistingNPC1 = GetObjectByTag(sNPCTagToCheck1);
  
    
    if  ( (nJournalEntry1 == 2) && (!GetIsObjectValid(oExistingNPC1)))
    {
         UT_CreateObject(OBJECT_TYPE_CREATURE, "spectre1f", lSpawn);
     UT_CreateObject(OBJECT_TYPE_CREATURE, "spectre2f", lSpawn);
         UT_CreateObject(OBJECT_TYPE_CREATURE, "spectre3f", lSpawn);
        
       
}
  //  if  ((nJournalEntry == 4)&& (!GetIsObjectValid(oExistingNPC2) ) )UT_CreateObject(OBJECT_TYPE_CREATURE, "savagef", lSpawn);
     
        
       

    
    }


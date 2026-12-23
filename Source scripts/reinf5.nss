#include "k_inc_utility"

void main() {
    
    location lSpawn = Location(Vector(-150.0, -145.2, 2.42), 0.0);
     int nJournalEntry1 = GetJournalEntry("bh_slequest");
  
    string sNPCTagToCheck1 = "security_chieff"; 
  
     object oExistingNPC1 = GetObjectByTag(sNPCTagToCheck1);
  
    
    if  ( (nJournalEntry1 == 2) && (!GetIsObjectValid(oExistingNPC1))) UT_CreateObject(OBJECT_TYPE_CREATURE, "security_chieff", lSpawn);
    
        
       

  //  if  ((nJournalEntry == 4)&& (!GetIsObjectValid(oExistingNPC2) ) )UT_CreateObject(OBJECT_TYPE_CREATURE, "savagef", lSpawn);
     
        
       

    
    }


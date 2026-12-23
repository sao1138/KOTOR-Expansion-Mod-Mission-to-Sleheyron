#include "k_inc_utility"

void main() {
    
    location lSpawn = Location(Vector(-100.0, -114.341, 2.435), 0.0);
     int nJournalEntry = GetJournalEntry("tt_slequest");
    string sNPCTagToCheck1 = "terenf"; 
    
     object oExistingNPC1 = GetObjectByTag(sNPCTagToCheck1);
     
    
    if  ( (nJournalEntry == 4) && (!GetIsObjectValid(oExistingNPC1))) 
    {
    UT_CreateObject(OBJECT_TYPE_CREATURE, "terenf", lSpawn);
        
    }
        
       

 
     
        
       

    
    }


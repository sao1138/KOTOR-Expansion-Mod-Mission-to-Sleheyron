#include "k_inc_utility"

void main() {
    
    location lSpawn = Location(Vector(2.89, -91.17, 2.435), 0.0);
     int nJournalEntry = GetJournalEntry("cz_protocol");
    string sNPCTagToCheck1 = "doc_selkf"; 
    
     object oExistingNPC1 = GetObjectByTag(sNPCTagToCheck1);
     
    
    if  ( (nJournalEntry == 5) && (!GetIsObjectValid(oExistingNPC1))) 
    {
    UT_CreateObject(OBJECT_TYPE_CREATURE, "doc_selkf", lSpawn);
        UT_CreateObject(OBJECT_TYPE_CREATURE, "drdwarczf", lSpawn);
        UT_CreateObject(OBJECT_TYPE_CREATURE, "drdwarczf2", lSpawn);
    }
        
       

 
     
        
       

    
    }


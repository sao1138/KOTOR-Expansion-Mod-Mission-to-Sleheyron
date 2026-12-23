#include "k_inc_utility"

void main() {
    
    location lSpawn = Location(Vector(-37.7, -102.7, 2.435), 0.0);
     int nJournalEntry = GetJournalEntry("wk_slequest");
    string sNPCTagToCheck1 = "slem_wookf"; 
    string sNPCTagToCheck2 = "slem_trandof"; 
     object oExistingNPC1 = GetObjectByTag(sNPCTagToCheck1);
     object oExistingNPC2 = GetObjectByTag(sNPCTagToCheck2);
    
    if  ( (nJournalEntry == 3) && (!GetIsObjectValid(oExistingNPC1))) UT_CreateObject(OBJECT_TYPE_CREATURE, "slem_wookf", lSpawn);
    
        
       

    if  ((nJournalEntry == 4)&& (!GetIsObjectValid(oExistingNPC2) ) )UT_CreateObject(OBJECT_TYPE_CREATURE, "slem_trandof", lSpawn);
     
        
       

    
    }


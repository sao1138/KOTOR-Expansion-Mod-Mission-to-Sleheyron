#include "k_inc_utility"

void main() {
    
    location lSpawn = Location(Vector(-37.7, -102.7, 2.435), 0.0);
     int nJournalEntry1 = GetJournalEntry("ww_slequest");
    int nJournalEntry2 = GetJournalEntry("ar_slequest");
    string sNPCTagToCheck1 = "strike_leaderf"; 
   // string sNPCTagToCheck2 = "savagef"; 
     object oExistingNPC1 = GetObjectByTag(sNPCTagToCheck1);
  //   object oExistingNPC2 = GetObjectByTag(sNPCTagToCheck2);
    
    if  ( (nJournalEntry1 == 5) && (!GetIsObjectValid(oExistingNPC1))) UT_CreateObject(OBJECT_TYPE_CREATURE, "strike_leaderf", lSpawn);
    
        
       

  //  if  ((nJournalEntry == 4)&& (!GetIsObjectValid(oExistingNPC2) ) )UT_CreateObject(OBJECT_TYPE_CREATURE, "savagef", lSpawn);
     
        
       

    
    }


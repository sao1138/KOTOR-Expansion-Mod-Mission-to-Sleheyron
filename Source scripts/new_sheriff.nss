#include "k_inc_utility"


void main()
{
     
                   object oFS = GetObjectByTag("sheriff_r");
      location lSpawn = Location(Vector(0.0, -11.0, 0.0), 81.77);
       int nJournalEntry = GetJournalEntry("slequest");
    
        if (nJournalEntry >= 60)  DestroyObject(GetObjectByTag("security_chief"));
    if ( (nJournalEntry >= 70) && (!GetLoadFromSaveGame() ) && (!GetIsObjectValid(oFS)) ) UT_CreateObject(OBJECT_TYPE_CREATURE, "sheriff_r", lSpawn);

    }

       
    


#include "k_inc_utility"


void main() {
    
    object oPC = GetFirstPC();
  object t3 = GetObjectByTag("x_t3m4");
  location lSpawn1 = Location(Vector(43.802971, 46.975723, 1.8), -120.529704);
          int nJournalEntry = GetJournalEntry("slequest");
    
   if (!GetIsObjectValid(t3) )
    {
     UT_CreateObject(OBJECT_TYPE_CREATURE, "x_t3m4", lSpawn1) ;
    }
   //    if ((nJournalEntry >= 60) && (!GetLoadFromSaveGame()) && (!GetIsObjectValid(t3) ) ) UT_CreateObject(OBJECT_TYPE_CREATURE, "x_t3m4", lSpawn1);
    
    }
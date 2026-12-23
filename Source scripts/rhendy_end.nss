#include "k_inc_utility"

void main()
{        location lSpawn = Location(Vector(-0.9, -11.0, 2.5), 81.77);
    object oDoor = GetObjectByTag("slemf99_dor1");
    object oPC = GetFirstPC();
    object oSlem = GetObjectByTag("rhendy_f");
     int nJournalEntry = GetJournalEntry("slequest");
    
      DelayCommand(0.1, AssignCommand(oDoor,ActionOpenDoor(oDoor)));
  if (GetIsObjectValid(oPC) && !GetIsObjectValid(oSlem) ) DelayCommand(2.0, UT_CreateObject(OBJECT_TYPE_CREATURE, "rhendy_f", lSpawn));
      

    
    
    
       DelayCommand(3.0, AssignCommand(oPC, ActionStartConversation(oSlem, "finale_speech", FALSE, FALSE)));
    
    
   
  //  if (nJournalEntry >= 40)  DestroyObject(GetObjectByTag("p_vima_sunrider"));
}
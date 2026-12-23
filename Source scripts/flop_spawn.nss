#include "k_inc_utility" // Include the utility script in the merged script



/*
void StartJaraConversation(object oPC, object oFlop)
{
    if (!GetIsInConversation(oFlop))
    {
        AssignCommand(oPC, ActionStartConversation(oFlop, "", FALSE, FALSE));
    }
}
*/




int StartingConditional()
{
    int nJournalEntry = GetJournalEntry("slequest");
    object oPC = GetFirstPC();
     object oFlop = GetObjectByTag("forcay_flop");
    
    if ((nJournalEntry == 30) && (!GetIsObjectValid(oFlop)) )
   
    
   
     {
        // The condition is met, trigger the second script's functionality directly here
        location lSpawn = Location(Vector(32.14, 51.23, 0.0), 0.0);
        UT_CreateObject(OBJECT_TYPE_CREATURE, "forcay_flop", lSpawn);
        return TRUE; // Indicate that the condition was met
        }

        
        
         //        if (GetIsObjectValid(oPC) && GetIsObjectValid(oFlop))
//   {
  //      DelayCommand(4.0f, StartJaraConversation(oPC, oFlop));
  //  }
  //  }
    return FALSE; // Indicate that the condition was not met
}
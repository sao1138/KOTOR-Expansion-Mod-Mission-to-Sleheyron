

#include "k_inc_debug"
#include "k_inc_generic"

void main()
{
    object oFist = OBJECT_SELF;
  
     int nJournalEntry = GetJournalEntry("slequest");
    if (nJournalEntry >= 70)
    
    {
    DelayCommand(0.2,ChangeToStandardFaction(oFist,STANDARD_FACTION_HOSTILE_1));
    
    DelayCommand(0.3,GN_DetermineCombatRound());
        
        }
}


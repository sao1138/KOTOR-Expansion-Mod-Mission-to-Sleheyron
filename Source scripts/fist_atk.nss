

#include "k_inc_debug"
#include "k_inc_generic"

void main()
{
    object oFist = GetObjectByTag("bloodfist4");
  
    
    
    DelayCommand(0.2,ChangeToStandardFaction(oFist,STANDARD_FACTION_HOSTILE_1));
    
    DelayCommand(0.3,GN_DetermineCombatRound());
}


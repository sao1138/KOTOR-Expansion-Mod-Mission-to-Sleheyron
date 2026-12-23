

#include "k_inc_debug"
#include "k_inc_generic"

void main()
{
    object oFS = GetObjectByTag("slemsithcomm01");
    object oBow = GetObjectByTag("slemsithtroop01");
    object oAxe = GetObjectByTag("slemsithtroop02");
 
    
    
  
    DelayCommand(0.2,ChangeToStandardFaction(oFS,STANDARD_FACTION_HOSTILE_1));
    DelayCommand(0.2,ChangeToStandardFaction(oBow,STANDARD_FACTION_HOSTILE_1));
    DelayCommand(0.2,ChangeToStandardFaction(oAxe,STANDARD_FACTION_HOSTILE_1));
    DelayCommand(0.3,GN_DetermineCombatRound());
}


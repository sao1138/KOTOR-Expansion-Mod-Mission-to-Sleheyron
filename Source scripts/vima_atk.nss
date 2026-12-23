

#include "k_inc_debug"
#include "k_inc_generic"

void main()
{
    object oFist = GetObjectByTag("p_vimasunrider");
  
    RemoveAvailableNPC(7);
    
    ChangeToStandardFaction(oFist,STANDARD_FACTION_HOSTILE_1);
    
    DelayCommand(0.1,GN_DetermineCombatRound());
}


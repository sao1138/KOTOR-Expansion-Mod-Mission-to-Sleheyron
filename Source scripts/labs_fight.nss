

#include "k_inc_debug"
#include "k_inc_generic"

void main()
{
    object oFS = GetObjectByTag("axe_labs");
    object oBow = GetObjectByTag("iriaxe01l");
    object oAxe = GetObjectByTag("iriaxe02l");
      object oAxe2 = GetObjectByTag("bowmanl");
 object oBow2 = GetObjectByTag("bowman2l");
     object oPlayer = GetPCSpeaker();
    
       
         AssignCommand(oBow2, ActionAttack(oPlayer) ); 
        AssignCommand(oFS, ActionAttack(oPlayer) ); 
        AssignCommand(oBow, ActionAttack(oPlayer) ); 
        AssignCommand(oAxe2, ActionAttack(oPlayer) ); 
            AssignCommand(oAxe, ActionAttack(oPlayer) ); 
    
    
    DelayCommand(0.2,ChangeToStandardFaction(oBow2,STANDARD_FACTION_HOSTILE_1));
    DelayCommand(0.2,ChangeToStandardFaction(oFS,STANDARD_FACTION_HOSTILE_1));
    DelayCommand(0.2,ChangeToStandardFaction(oBow,STANDARD_FACTION_HOSTILE_1));
    DelayCommand(0.2,ChangeToStandardFaction(oAxe,STANDARD_FACTION_HOSTILE_1));
       DelayCommand(0.2,ChangeToStandardFaction(oAxe2,STANDARD_FACTION_HOSTILE_1));
    
 
    
    
    DelayCommand(0.3,GN_DetermineCombatRound());
}




#include "k_inc_debug"
#include "k_inc_generic"

void main()
{
    object oFS = GetObjectByTag("forceslayer");
    object oBow = GetObjectByTag("bowman");
    object oAxe = GetObjectByTag("iriaxe01");
    object oMan = GetObjectByTag("bowman2");
    object oBlood = GetObjectByTag("iriaxe02");
    object oForcay = GetObjectByTag("forcay_dead");
        object oPlayer = GetPCSpeaker();
    
    ChangeToStandardFaction(oForcay,STANDARD_FACTION_FRIENDLY_1);
    DelayCommand(0.2,ChangeToStandardFaction(oMan,STANDARD_FACTION_HOSTILE_1));
    DelayCommand(0.2,ChangeToStandardFaction(oBlood,STANDARD_FACTION_HOSTILE_1));
    DelayCommand(0.2,ChangeToStandardFaction(oFS,STANDARD_FACTION_HOSTILE_1));
    DelayCommand(0.2,ChangeToStandardFaction(oBow,STANDARD_FACTION_HOSTILE_1));
    DelayCommand(0.2,ChangeToStandardFaction(oAxe,STANDARD_FACTION_HOSTILE_1));
    
    DelayCommand(0.3, AssignCommand(oFS, ActionAttack(oForcay)) );
    
        AssignCommand(oBow, ActionAttack(oPlayer) ); 
        AssignCommand(oAxe, ActionAttack(oPlayer) ); 
        AssignCommand(oMan, ActionAttack(oPlayer) ); 
        AssignCommand(oBlood, ActionAttack(oPlayer) ); 
      
    
    
    DelayCommand(0.4,GN_DetermineCombatRound());
}


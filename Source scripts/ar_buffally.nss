#include "k_inc_utility"


void main(){

    int nWave = GetGlobalNumber("SLEM_WAVE");

    int nBonus = nWave;
    
    int nBonusHP = nBonus * 5;
    
    // Get the NPC object
    object oNPC = OBJECT_SELF; 
    object oPlayer = GetPCSpeaker();
    

    // Make the NPC attack the player
    //AssignCommand(oNPC, ActionAttack(oPlayer) ); 



    if (nBonus > 0)

    {

        // Define the stat increases

        effect eStr = EffectAbilityIncrease(ABILITY_STRENGTH, nBonus);

        effect eDex = EffectAbilityIncrease(ABILITY_DEXTERITY, nBonus);

        effect eAtk = EffectAttackIncrease(nBonus);

        effect eAC = EffectAttackIncrease(nBonus);
        
   //     effect eSaves = EffectSavingThrowIncrease(SAVING_THROW_ALL, nBonus);
        
       effect eHP = EffectTemporaryHitpoints(nBonusHP);

        // Link effects together

        effect eLink = EffectLinkEffects(eStr, eDex);

        eLink = EffectLinkEffects(eLink, eAtk);



        // Apply to the NPC spawning

        ApplyEffectToObject(DURATION_TYPE_PERMANENT, eLink, OBJECT_SELF);
       ApplyEffectToObject(DURATION_TYPE_PERMANENT, eAC, OBJECT_SELF);
             //   ApplyEffectToObject(DURATION_TYPE_PERMANENT, eSaves, OBJECT_SELF);
                       ApplyEffectToObject(DURATION_TYPE_PERMANENT, eHP, OBJECT_SELF);
        
        

    } }
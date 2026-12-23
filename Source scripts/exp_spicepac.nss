#include "k_inc_debug"
#include "k_inc_force"

void main()
{
    object oPC = GetFirstPC(); // Get the player character (assuming the stim is used by the player)
    
    int nSkill = ( 30 + ( (GetSkillRank(SKILL_TREAT_INJURY)) * 3) + GetSkillRank(SKILL_TREAT_INJURY, OBJECT_SELF) ); // Get player's Treat Injury skill
    effect eApplyEffect; // Declare an effect variable to hold the created effects
	effect eHeal = EffectHeal(nSkill);
	effect eLink = EffectHeal(nSkill);
	int nIcon;
    int bHeal = TRUE;
    
    // Random(5) generates a number from 0 to 4. Add 1 to get a roll from 1 to 5.
    int nRandomRoll = Random(5) + 1;

    // A base healing amount or calculation could go here if the stim also heals health
    // For example:
    // int nHealingAmount = 10 + (nSkill / 2); // Example healing based on skill


    if (nRandomRoll == 1)
    {
        // Option 1 (20% chance): Strong and Fast
        eApplyEffect = EffectAbilityIncrease(ABILITY_STRENGTH, 4);
        ApplyEffectToObject(DURATION_TYPE_TEMPORARY, eApplyEffect, oPC, 6.0f); // Apply for 3 rounds
        eApplyEffect = EffectAbilityIncrease(ABILITY_DEXTERITY, 4);
        ApplyEffectToObject(DURATION_TYPE_TEMPORARY, eApplyEffect, oPC, 6.0f); // Apply for 3 rounds

        SendMessageToPC(oPC, "That stim made you feel extra strong and fast!");
        ApplyEffectToObject(DURATION_TYPE_INSTANT, eHeal, OBJECT_SELF);
        ActionStartConversation(oPC, "spice1");
    }
    else if (nRandomRoll == 2)
    {
        // Option 2 (20% chance): Sluggish
        eApplyEffect = EffectAbilityDecrease(ABILITY_STRENGTH, 4);
        ApplyEffectToObject(DURATION_TYPE_TEMPORARY, eApplyEffect, oPC, 6.0f); // Apply for 3 rounds
        eApplyEffect = EffectAbilityDecrease(ABILITY_DEXTERITY, 4);
        ApplyEffectToObject(DURATION_TYPE_TEMPORARY, eApplyEffect, oPC, 6.0f); // Apply for 3 rounds

        SendMessageToPC(oPC, "That stim made you feel sluggish!");
        ApplyEffectToObject(DURATION_TYPE_INSTANT, eHeal, OBJECT_SELF);
        ActionStartConversation(oPC, "spice2");
    }
    else if (nRandomRoll == 3)
    {
        // Option 3 (20% chance): Sick
        eApplyEffect = EffectPoison(3); // EffectPoison needs a poison level
        ApplyEffectToObject(DURATION_TYPE_TEMPORARY, eApplyEffect, oPC, 6.0f); // Apply for 3 rounds
        eApplyEffect = EffectHorrified();
        ApplyEffectToObject(DURATION_TYPE_TEMPORARY, eApplyEffect, oPC, 6.0f); // Apply for 3 rounds

        SendMessageToPC(oPC, "That stim made you feel extremely sick!");
        ApplyEffectToObject(DURATION_TYPE_INSTANT, eHeal, OBJECT_SELF);
        ActionStartConversation(oPC, "spice3");
    }
    else if (nRandomRoll == 4)
    {
        // Option 4 (20% chance): Healthy (Assuming some base healing here)
        // You would typically apply a heal effect or restore HP here.
        // For example: eApplyEffect = EffectHeal(nHealingAmount);
        // ApplyEffectToObject(DURATION_TYPE_INSTANT, eApplyEffect, oPC);
        SendMessageToPC(oPC, "That stim made you feel healthy!");
        ApplyEffectToObject(DURATION_TYPE_INSTANT, eHeal, OBJECT_SELF);
        Sp_RemoveSpecificEffect(EFFECT_TYPE_POISON, OBJECT_SELF);
        eApplyEffect = EffectAbilityDecrease(ABILITY_CONSTITUTION, 4);
        ApplyEffectToObject(DURATION_TYPE_TEMPORARY, eApplyEffect, OBJECT_SELF, 6.0f); // Apply for 3 rounds
        ActionStartConversation(oPC, "spice4");
    }
    else if (nRandomRoll == 5) // Now checking for 5, as Random(5) + 1 gives 1-5
    {
        // Option 5 (20% chance): Just Fine
        SendMessageToPC(oPC, "That stim made you feel... just fine.");
        ApplyEffectToObject(DURATION_TYPE_INSTANT, eHeal, OBJECT_SELF);
        ActionStartConversation(oPC, "spice5");
    }
    // Note: The nSkill calculation logic inside each block seems redundant and its purpose unclear after applying effects.
    // If it's meant to modify a skill for a temporary buff, it would be part of an effect.
    // As it stands, 'nSkill' is recalculated locally but its new value isn't used.
}
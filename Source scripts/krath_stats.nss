void main()
{
    object oUser = GetLastUsedBy(); // Get the character that used the item

    if (GetIsObjectValid(oUser))
    {
        // Apply the permanent attribute changes
        ApplyEffectToObject(DURATION_TYPE_PERMANENT, EffectAbilityDecrease(ABILITY_STRENGTH, 8), oUser);
        ApplyEffectToObject(DURATION_TYPE_PERMANENT, EffectAbilityIncrease(ABILITY_DEXTERITY, 6), oUser);
        ApplyEffectToObject(DURATION_TYPE_PERMANENT, EffectAbilityIncrease(ABILITY_INTELLIGENCE, 2), oUser); // Added Intelligence boost
    }
}
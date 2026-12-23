void main()
{
    object oTarget = GetEnteringObject();

    // Apply the instant death effect to any entering object
    ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectDeath(), oTarget);

    // Optional: You can add visual or sound effects here
    // PlaySound("trap_trigger");
    // ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_FNF_POISON), oTarget);

    // Optional: You can display a message (will only be seen by PCs)
    // if (GetIsPC(oTarget))
    // {
    //     SendMessageToPC(oTarget, "You have triggered a deadly trap!");
    // }
}
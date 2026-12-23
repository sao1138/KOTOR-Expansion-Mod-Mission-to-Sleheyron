void main()
{
    object oTarget = GetEnteringObject();
    
    
    
    
    
    int nEnabled;
    
    
    object oMineController4 = GetObjectByTag("slem_ar_mines4");
    object oImmune1 = GetObjectByTag("ar_krayt");
        object oImmune2 = GetObjectByTag("ar_zakkeg");
    
    
if ( (GetLocalBoolean(oMineController4, nEnabled) == TRUE) &&  (oTarget != oImmune1) && (oTarget != oImmune2))
    
    {

    // Apply the instant death effect to any entering object
    ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectDeath(), oTarget);

    // Optional: You can add visual or sound effects here
    // PlaySound("trap_trigger");
     ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectVisualEffect(VFX_FNF_GRENADE_PLASMA), oTarget);
        }

}
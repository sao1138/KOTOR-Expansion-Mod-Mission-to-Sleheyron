void main()
{

    object oTarget = GetObjectByTag("cz_surv");

   

    DelayCommand(1.0f,ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectDeath(), oTarget));
        
    ;
}
void main()
{
    
    object oTarget = GetObjectByTag("skeev_snuk");

    
  
SetGlobalFadeOut(1.0, 4.0);
    DelayCommand(1.0f,ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectDeath(), oTarget));
        SetGlobalFadeIn(4.0, 1.0);
    
}
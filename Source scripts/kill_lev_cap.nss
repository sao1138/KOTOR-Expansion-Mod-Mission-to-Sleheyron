void main()
{
    
    object oTarget = GetObjectByTag("levcap");

    
  
    DelayCommand(1.0f,ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectDeath(), oTarget));
    
}
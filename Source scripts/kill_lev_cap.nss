void main()
{
    object oTarget = GetObjectByTag("levcap");
    object oT3Trig = GetObjectByTag("lev40_t3cs");

    if (GetIsObjectValid(oT3Trig))
    {
        DestroyObject(oT3Trig);
    }

    DelayCommand(1.0f, ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectDeath(), oTarget));
}

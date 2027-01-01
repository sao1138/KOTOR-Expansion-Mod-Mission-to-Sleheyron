void main()
{
    object oTarget = GetObjectByTag("levcap");
    object oT3Trig = GetObjectByTag("lev40_t3cs");

    if (GetIsObjectValid(oT3Trig))
    {
        DestroyObject(oT3Trig);
    }

    if (GetIsObjectValid(oTarget))
    {
        SetLocalBoolean(oTarget, 10, TRUE);
        SetCommandable(FALSE, oTarget);
        ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectDeath(), oTarget);
    }
}

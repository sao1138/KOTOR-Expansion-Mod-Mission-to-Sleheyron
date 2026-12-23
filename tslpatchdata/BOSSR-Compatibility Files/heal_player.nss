void main() {
    object oGhost = GetObjectByTag("sithghost5", 0);
    object oSin = GetObjectByTag("tem_sin", 0);
    if (GetIsObjectValid(oSin)) {
        SetLockOrientationInDialog(oSin, TRUE);
        AssignCommand(oSin, SetFacing(180.0));
    }
    object oPC = GetFirstPC();
    int nCurHP = GetCurrentHitPoints(oPC);
    int nMaxHP = GetMaxHitPoints(oPC);
    int nHealHP = nMaxHP - nCurHP;
    int nCurFP = GetCurrentForcePoints(oPC);
    int nMaxFP = GetMaxForcePoints(oPC);
    int nHealFP = nMaxFP - nCurFP;
    ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectHeal(nHealHP), oPC, 0.0);
    ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectHealForcePoints(nHealFP), oPC, 0.0);
}

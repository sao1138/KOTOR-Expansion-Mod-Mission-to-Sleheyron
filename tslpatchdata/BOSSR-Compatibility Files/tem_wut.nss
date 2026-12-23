void ClearStasisOnObject(object oTarget) {
    if (!GetIsObjectValid(oTarget)) {
        return;
    }
    SetCommandable(TRUE, oTarget);
    effect eEff = GetFirstEffect(oTarget);
    while (GetIsEffectValid(eEff)) {
        int nType = GetEffectType(eEff);
        if (nType == EFFECT_TYPE_INVALIDEFFECT || nType == EFFECT_TYPE_PARALYZE || nType == EFFECT_TYPE_STUNNED || nType == EFFECT_TYPE_VISUAL || nType == EFFECT_TYPE_BEAM) {
            RemoveEffect(oTarget, eEff);
        }
        eEff = GetNextEffect(oTarget);
    }
    AssignCommand(oTarget, ClearAllEffects());
}

void main() {
    object oPC = GetFirstPC();
    object oBastila = GetObjectByTag("bastila", 0);
    ClearStasisOnObject(oPC);
    if (GetIsObjectValid(oBastila) && oBastila != oPC) {
        ClearStasisOnObject(oBastila);
    }
    CreateObject(OBJECT_TYPE_CREATURE, "tem_solomon", Location(Vector(-243.0, 16.99, 0.0), 0.0), FALSE);
}

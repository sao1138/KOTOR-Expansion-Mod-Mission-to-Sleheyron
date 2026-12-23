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
    AssignCommand(oTarget, ClearAllActions());
    AssignCommand(oTarget, ActionPlayAnimation(ANIMATION_LOOPING_PAUSE, 1.0, 0.1));
}

void main() {
    object oStarter = GetObjectByTag("tem_starter", 0);
    object oArea = GetArea(OBJECT_SELF);
    DelayCommand(1.0, ExecuteScript("tem_wut", oArea, -1));
    SwitchPlayerCharacter(0);
    object oPC = GetFirstPC();
    object oBastila = GetObjectByTag("bastila", 0);
    ClearStasisOnObject(oPC);
    if (GetIsObjectValid(oBastila) && oBastila != oPC) {
        ClearStasisOnObject(oBastila);
    }
    AssignCommand(oPC, ActionDoCommand(SetFacing(80.0)));
    AssignCommand(oStarter, ActionDoCommand(DestroyObject(oStarter, 0.0, FALSE, 0.0)));
    SetGlobalFadeIn(0.0, 3.0, 0.0, 0.0, 0.0);
}

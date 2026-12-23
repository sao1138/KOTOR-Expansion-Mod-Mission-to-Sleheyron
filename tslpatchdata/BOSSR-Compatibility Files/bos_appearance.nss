void main() {
    object oPC = GetFirstPC();
    effect eDisguise = EffectDisguise(#2DAMEMORY60#);
    ApplyEffectToObject(DURATION_TYPE_PERMANENT, eDisguise, oPC, 0.0);
}

void main() {
    effect eDisguise = EffectDisguise(#2DAMEMORY86#);
    object oPC = GetFirstPC();
    AssignCommand(oPC, ApplyEffectToObject(DURATION_TYPE_PERMANENT, eDisguise, oPC, 0.0));
}

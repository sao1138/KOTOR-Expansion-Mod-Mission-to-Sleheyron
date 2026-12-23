void main() {
    effect eDisguise = EffectDisguise(#2DAMEMORY3#);
    object oPC = GetFirstPC();
    AssignCommand(oPC, ApplyEffectToObject(DURATION_TYPE_PERMANENT, eDisguise, oPC, 0.0));
}

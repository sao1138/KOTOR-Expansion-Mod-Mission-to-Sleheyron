void main() {
    object oMessenger = GetObjectByTag("rsp_messenger", 0);
    effect eDisguise = EffectDisguise(#2DAMEMORY77#);
    ApplyEffectToObject(DURATION_TYPE_PERMANENT, eDisguise, oMessenger, 0.0);
}

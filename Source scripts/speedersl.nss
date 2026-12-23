void LoopTinker();
void LoopTinker() {
    int nRandom = d3();
    int nAnim;
    float fDuration;

    if (nRandom == 1) {
        nAnim = 11;
        fDuration = 4.0;
    }
    else if (nRandom == 2) {
        nAnim = 10;
        fDuration = 5.0;
    }
    else {
        nAnim = 15;
        fDuration = 3.0;
    }

    ActionPlayAnimation(nAnim, 1.0, fDuration);
    ActionDoCommand(LoopTinker());
}

void StartTinker() {
    object oTarget = GetObjectByTag("JnkSpdr2");
    if (GetIsObjectValid(oTarget)) {
        ClearAllActions();
        SetFacingPoint(GetPosition(oTarget));
        LoopTinker();
    }
}

void main() {
    ExecuteScript("k_def_spawn01", OBJECT_SELF);

    object oTarget = GetObjectByTag("JnkSpdr2");
    float fDelay = 0.5;

    if (GetIsObjectValid(oTarget)) {
        DelayCommand(fDelay, ClearAllActions());
        DelayCommand(fDelay + 0.1, ActionDoCommand(SetFacingPoint(GetPosition(oTarget))));
        DelayCommand(fDelay + 0.2, LoopTinker());
    }
}
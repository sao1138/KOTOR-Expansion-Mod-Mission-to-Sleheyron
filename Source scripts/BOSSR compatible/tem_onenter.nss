void UT_SetPlotBooleanFlag(object oTarget, int nFlag, int nValue) {
    SetLocalBoolean(OBJECT_SELF, nFlag, nValue);
}

void PlayDead() {
    ClearAllActions();
    ActionPlayAnimation(ANIMATION_LOOPING_DEAD, 1.0, -1.0);
    UT_SetPlotBooleanFlag(OBJECT_SELF, 0, FALSE);
}

void main() {
    object oArea = GetArea(OBJECT_SELF);
    int nMusic = 0;
    object oLol2 = GetObjectByTag("tem_lol2");
    object oPC = GetFirstPC();
    object oBastila = GetObjectByTag("bastila");
    object oBla = GetObjectByTag("tem_bla");
    object oBla2 = GetObjectByTag("tem_bla2");
    object oSolomon3 = GetObjectByTag("tem_solomon3");

    if (GetEnteringObject() == oPC && GetGlobalNumber("Tar_ZelkaRm") == 97) {
        if (GetIsObjectValid(oBastila)) {
            SetCommandable(TRUE, oBastila);
            AssignCommand(oBastila, ClearAllEffects());
            AssignCommand(oBastila, ClearAllActions());
            DestroyObject(oBastila);
        }
        int nTrack = 0;
        MusicBackgroundStop(oArea);
        MusicBackgroundChangeDay(oArea, nTrack);
        MusicBackgroundChangeNight(oArea, nTrack);
        MusicBackgroundPlay(oArea);
        object oMechanic = GetObjectByTag("tem_mechanic");
        object oCharlie = GetObjectByTag("wst_charlie");
        object oKobFake = GetObjectByTag("tem_kobfake");
        AssignCommand(oKobFake, ActionDoCommand(DestroyObject(oKobFake)));
        SetCommandable(TRUE, oMechanic);
        AssignCommand(oMechanic, ClearAllEffects());
        AssignCommand(oMechanic, ClearAllActions());
        AssignCommand(oSolomon3, ClearAllEffects());
        AssignCommand(oSolomon3, ClearAllActions());
        AssignCommand(oSolomon3, ActionDoCommand(DestroyObject(oSolomon3)));
        AssignCommand(oCharlie, ClearAllEffects());
        AssignCommand(oCharlie, ClearAllActions());
        AssignCommand(oCharlie, ActionDoCommand(DestroyObject(oCharlie)));
        AssignCommand(oBla, ClearAllActions());
        AssignCommand(oBla, ActionDoCommand(DestroyObject(oBla)));
        DelayCommand(0.5, AssignCommand(oPC, JumpToLocation(Location(Vector(-0.03, 0.21, 0.0), 90.0))));
        AssignCommand(oMechanic, JumpToLocation(Location(Vector(0.09, 15.64, 0.0), 270.0)));
        CreateObject(OBJECT_TYPE_CREATURE, "wst_charlie2", Location(Vector(-1.13, 18.07, 0.0), 55.0));
        vector vNPC1 = Vector(0.11, 19.99, 6.08);
        location lNPC1 = Location(vNPC1, 270.0);
        object oNPC1 = SpawnAvailableNPC(1, lNPC1);
        if (GetIsObjectValid(oNPC1)) {
            SetCommandable(TRUE, oNPC1);
            AssignCommand(oNPC1, ClearAllEffects());
        }
        object oEnd = GetObjectByTag("tem_end");
        AssignCommand(oEnd, ActionStartConversation(GetFirstPC(), "tem_mechchat1", FALSE, CONVERSATION_TYPE_CINEMATIC, TRUE));
    }

    if (GetEnteringObject() == oPC && GetGlobalNumber("Tar_ZelkaRm") == 96) {
        object oCharlie = GetObjectByTag("wst_charlie");
        AssignCommand(oCharlie, PlayDead());
    }

    if (GetEnteringObject() == oPC && GetGlobalNumber("Tar_ZelkaRm") == 95) {
        if (GetIsObjectValid(oSolomon3) == FALSE) {
            CreateObject(OBJECT_TYPE_CREATURE, "tem_solomon3", Location(Vector(-0.13, 0.45, 0.0), 270.0));
            vector vPC = Vector(-0.03, 0.21, 0.0);
            location lPC = Location(vPC, 90.0);
            AssignCommand(oPC, JumpToLocation(lPC));
        }
        AssignCommand(oPC, ClearAllEffects());
        AssignCommand(oPC, ClearAllActions());
        AssignCommand(oSolomon3, ClearAllActions());
        object oEnd = GetObjectByTag("tem_end");
        AssignCommand(oEnd, ActionStartConversation(GetFirstPC(), "tem_end2", FALSE, CONVERSATION_TYPE_CINEMATIC, TRUE));
        ChangeToStandardFaction(GetObjectByTag("bastila"), STANDARD_FACTION_NEUTRAL);
        AssignCommand(oPC, JumpToLocation(Location(Vector(-0.15, -2.47, 0.0), 90.0)));
        object oMechanic = GetObjectByTag("tem_mechanic");
        object oCharlie = GetObjectByTag("wst_charlie");
        effect eParalyze = EffectCutSceneParalyze();
        eParalyze = EffectLinkEffects(eParalyze, EffectVisualEffect(2008));
        effect eVFX = EffectVisualEffect(2008);
        AssignCommand(oMechanic, ActionDoCommand(ApplyEffectToObject(DURATION_TYPE_PERMANENT, eParalyze, oMechanic)));
        AssignCommand(oMechanic, SetCommandable(FALSE, oMechanic));
        effect eDisguise = EffectDisguise(#2DAMEMORY86#);
        ApplyEffectToObject(DURATION_TYPE_PERMANENT, eDisguise, oSolomon3);
        ApplyEffectToObject(DURATION_TYPE_PERMANENT, eParalyze, oCharlie);
        AssignCommand(oCharlie, PlayDead());
        SetCommandable(FALSE, oCharlie);
        object oLol = GetObjectByTag("tem_lol");
        ActionDoCommand(DestroyObject(oLol));
        object oPowerBall = GetObjectByTag("PowerBall");
        AssignCommand(oPowerBall, ActionDoCommand(DestroyObject(oPowerBall)));
        object oSolomon = GetObjectByTag("tem_solomon");
        AssignCommand(oSolomon, ActionDoCommand(DestroyObject(oSolomon)));
        CreateObject(OBJECT_TYPE_CREATURE, "tem_kobfake", Location(Vector(0.0, 18.98, 0.0), 270.0));
    }

    if (GetEnteringObject() == oPC && GetGlobalNumber("Tar_ZelkaRm") == 93 && GetIsObjectValid(oBastila) == TRUE) {
        AssignCommand(oBastila, ClearAllEffects());
        SetGoodEvilValue(oPC, 60);
        AssignCommand(oBastila, ActionPlayAnimation(22, 1.0, 7.0));
        object oTarget2 = GetObjectByTag("tem_target2");
        object oKobayashi = GetObjectByTag("orn_kobayashi");
        object oBastila2 = GetObjectByTag("bastila");
        effect eBeam1 = EffectBeam(2029, oTarget2, BODY_NODE_HEAD);
        effect eBeam2 = EffectBeam(2029, oSolomon3, BODY_NODE_HEAD);
        effect eBeam3 = EffectBeam(2037, oTarget2, BODY_NODE_HEAD);
        effect eBeam4 = EffectBeam(2037, oSolomon3, BODY_NODE_HEAD);
        effect eVFX1 = EffectVisualEffect(1009);
        vector vLoc = Vector(-0.03, 0.21, 0.0);
        location lLoc = Location(vLoc, 0.0);
        effect eVFX2 = EffectVisualEffect(3010);
        effect eVFX3 = EffectVisualEffect(3003);
        DelayCommand(1.0, ApplyEffectToObject(DURATION_TYPE_TEMPORARY, eBeam1, oBastila2, 7.0));
        DelayCommand(1.0, ApplyEffectToObject(DURATION_TYPE_TEMPORARY, eBeam3, oBastila2, 7.0));
    }

    if (GetEnteringObject() == oPC && GetGlobalNumber("Tar_ZelkaRm") == 92 && GetIsObjectValid(oLol2) == FALSE) {
        object oArea2 = GetArea(OBJECT_SELF);
        object oPowerBallSound = GetObjectByTag("tem_powerball");
        SoundObjectPlay(oPowerBallSound);
        int nTrack2 = 5;
        MusicBackgroundChangeDay(oArea2, nTrack2);
        MusicBackgroundChangeNight(oArea2, nTrack2);
        MusicBackgroundPlay(oArea2);
        vector vLoc1 = Vector(-0.03, 0.21, 0.0);
        location lLoc1 = Location(vLoc1, 90.0);
        object oSolomon = GetObjectByTag("tem_solomon");
        object oBastila2 = GetObjectByTag("bastila");
        AssignCommand(oSolomon, ActionDoCommand(DestroyObject(oSolomon)));
        CreateObject(OBJECT_TYPE_CREATURE, "orn_kobayashi", Location(Vector(-1.54, 51.68, 0.0), 45.0));
        CreateObject(OBJECT_TYPE_CREATURE, "wwt_charlie", Location(Vector(-3.23, 53.20, 0.0), 45.0));
        CreateObject(OBJECT_TYPE_CREATURE, "tem_mechanic", Location(Vector(2.07, 50.70, 0.0), 135.0));
        CreateObject(OBJECT_TYPE_PLACEABLE, "tem_lol2", Location(Vector(2.07, 50.70, 0.0), 135.0));
        ChangeToStandardFaction(GetObjectByTag("bastila"), STANDARD_FACTION_NEUTRAL);
        object oRWeap = GetItemInSlot(INVENTORY_SLOT_RIGHTWEAPON, oBastila2);
        object oLWeap = GetItemInSlot(INVENTORY_SLOT_LEFTWEAPON, oBastila2);
        AssignCommand(oBastila2, ActionPlayAnimation(22, 6.0, -1.0));
        AssignCommand(oBastila2, SetLockOrientationInDialog(oBastila2, FALSE));
        ActionDoCommand(SetCommandable(FALSE, oBastila2));
        object oTarget = GetObjectByTag("tem_target");
        effect eBeam1 = EffectBeam(2029, oBastila2, BODY_NODE_HEAD);
        effect eBeam2 = EffectBeam(2037, oBastila2, BODY_NODE_HEAD);
        ApplyEffectToObject(DURATION_TYPE_TEMPORARY, eBeam1, GetObjectByTag("tem_target2"), 2.0);
        ApplyEffectToObject(DURATION_TYPE_TEMPORARY, eBeam2, GetObjectByTag("tem_target2"), 2.0);
        vector vVFX = Vector(0.10, 6.68, 0.0);
        location lVFX = Location(vVFX, 0.0);
        effect eVFX = EffectVisualEffect(3003);
        ApplyEffectAtLocation(DURATION_TYPE_INSTANT, eVFX, lVFX);
        CreateObject(OBJECT_TYPE_PLACEABLE, "plc_powerball", Location(Vector(0.0, 0.0, 0.5), 0.0));
        CreateObject(OBJECT_TYPE_CREATURE, "tem_ghostrun1", Location(Vector(0.10, 6.68, 0.0), 90.0));
        vector vUnused = Vector(-0.14, 53.0, 0.0);
        location lUnused = Location(vUnused, 90.0);
        SetGoodEvilValue(oBastila2, 35);
    }
    else if (GetEnteringObject() == oPC && GetGlobalNumber("Tar_ZelkaRm") < 92) {
        SetSoloMode(TRUE);
        vector v1 = Vector(-0.03, 0.21, 0.0);
        location l1 = Location(v1, 90.0);
        vector v2 = Vector(-0.14, 60.67, 0.0);
        location l2 = Location(v2, 90.0);
        object oCand = GetObjectByTag("Cand");
        object oCarth = GetObjectByTag("Carth");
        object oHK47 = GetObjectByTag("HK47");
        object oJolee = GetObjectByTag("Jolee");
        object oJuhani = GetObjectByTag("Juhani");
        object oMission = GetObjectByTag("Mission");
        object oT3M4 = GetObjectByTag("T3-M4");
        object oZaalbar = GetObjectByTag("Zaalbar");
        object oBastila2 = GetObjectByTag("bastila");
        object oStarter = GetObjectByTag("tem_starter");
        AssignCommand(oPC, ClearAllActions());
        AssignCommand(oCand, ClearAllActions());
        AssignCommand(oCarth, ClearAllActions());
        AssignCommand(oHK47, ClearAllActions());
        AssignCommand(oJolee, ClearAllActions());
        AssignCommand(oJuhani, ClearAllActions());
        AssignCommand(oMission, ClearAllActions());
        AssignCommand(oT3M4, ClearAllActions());
        AssignCommand(oZaalbar, ClearAllActions());
        AssignCommand(oBastila2, ClearAllActions());
        AssignCommand(oStarter, JumpToLocation(l1));
        AssignCommand(oCand, JumpToLocation(l2));
        AssignCommand(oCarth, JumpToLocation(l2));
        AssignCommand(oHK47, JumpToLocation(l2));
        AssignCommand(oJolee, JumpToLocation(l2));
        AssignCommand(oJuhani, JumpToLocation(l2));
        AssignCommand(oMission, JumpToLocation(l2));
        AssignCommand(oT3M4, JumpToLocation(l2));
        AssignCommand(oZaalbar, JumpToLocation(l2));
        AssignCommand(oBastila2, JumpToLocation(l2));
        AssignCommand(oPC, JumpToLocation(l2));
        int nHP_PC = GetMaxHitPoints(oPC);
        int nHP_Bast = GetMaxHitPoints(oBastila2);
        int nHP_Cand = GetMaxHitPoints(oCand);
        int nHP_Carth = GetMaxHitPoints(oCarth);
        int nHP_HK47 = GetMaxHitPoints(oHK47);
        int nHP_Jolee = GetMaxHitPoints(oJolee);
        int nHP_Juhani = GetMaxHitPoints(oJuhani);
        int nHP_Mission = GetMaxHitPoints(oMission);
        int nHP_T3M4 = GetMaxHitPoints(oT3M4);
        int nHP_Zaalbar = GetMaxHitPoints(oZaalbar);
        ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectHeal(nHP_PC), oPC);
        ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectHeal(nHP_Bast), oBastila2);
        ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectHeal(nHP_Cand), oCand);
        ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectHeal(nHP_Carth), oCarth);
        ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectHeal(nHP_HK47), oHK47);
        ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectHeal(nHP_Jolee), oJolee);
        ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectHeal(nHP_Juhani), oJuhani);
        ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectHeal(nHP_Mission), oMission);
        ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectHeal(nHP_T3M4), oT3M4);
        ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectHeal(nHP_Zaalbar), oZaalbar);
        AssignCommand(oStarter, ActionStartConversation(GetFirstPC(), "tem_onenter"));
    }
}

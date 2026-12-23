void main()
{
    object oAttacker = GetObjectByTag("p_vimasunrider");
    object oTarget = GetObjectByTag("levcap");
    int nAnim = 239;

    
   // ActionPlayAnimation(oAttacker, 300);
	//DelayCommand(0.1, AssignCommand(oAttacker, CutsceneAttack(oTarget, nAnim, ATTACK_RESULT_HIT_SUCCESSFUL, 0)));
   // DelayCommand(0.1, AssignCommand(oAttacker, ActionPlayAnimation(300, 1.0, 1.0)));
    // DelayCommand(0.1, AssignCommand(oAttacker, ActionPlayAnimation(239, 1.0, 1.0)));
    
    
   AssignCommand(oAttacker, ActionCastFakeSpellAtObject (9, oTarget, 0));
    
     //  AssignCommand(oAttacker, ActionPlayAnimation(ANIMATION_FIREFORGET_TAUNT, 1.0, 3.0));
           AssignCommand(oTarget, ActionPlayAnimation(ANIMATION_FIREFORGET_CHOKE, 1.0, 7.0));
    
        
    ;
}
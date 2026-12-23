void main()
{
    object oAttacker = GetObjectByTag("bowman_duel1");
    object oTarget = GetObjectByTag("bloodaxe_duel1");

    
    AssignCommand(oAttacker, ActionAttack(oTarget));
    AssignCommand(oTarget, ActionAttack(oAttacker));

    
        
    ;
}
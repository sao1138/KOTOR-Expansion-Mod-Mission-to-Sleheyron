void main()
{
    
    object oTarget1 = GetObjectByTag("strike_leader");
    object oTarget2 = GetObjectByTag("striker1f");
	    object oTarget3 = GetObjectByTag("striker1m");
		    object oTarget4 = GetObjectByTag("striker2f");
			    object oTarget5 = GetObjectByTag("striker2m");

 
    DelayCommand(0.1, AssignCommand(oTarget1, ActionPlayAnimation(ANIMATION_LOOPING_READY, 1.0, 6.0)));
    DelayCommand(0.1, AssignCommand(oTarget2, ActionPlayAnimation(ANIMATION_LOOPING_READY, 1.0, 6.0)));
	    DelayCommand(0.1, AssignCommand(oTarget3, ActionPlayAnimation(ANIMATION_LOOPING_READY, 1.0, 6.0)));
		    DelayCommand(0.1, AssignCommand(oTarget4, ActionPlayAnimation(ANIMATION_LOOPING_READY, 1.0, 6.0)));
			    DelayCommand(0.1, AssignCommand(oTarget5, ActionPlayAnimation(ANIMATION_LOOPING_READY, 1.0, 6.0)));
    
   
    
}
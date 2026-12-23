void main()
{
    // Get the object with the tag "n_forceslayer".
    object oTarget1 = GetObjectByTag("p_vima_sunrider");
    
    object oTarget2 = GetObjectByTag("g_scarred");

    // Make the creature play the draw weapon animation.
    // AssignCommand tells the creature to perform the action.
    AssignCommand(oTarget2, ActionPlayAnimation(ANIMATION_LOOPING_TALK_FORCEFUL, 1.0, 2.0));
  //  AssignCommand (oPC, SetLightsaberPowered(oPC, 1, 1, 1));
    
   
    
}
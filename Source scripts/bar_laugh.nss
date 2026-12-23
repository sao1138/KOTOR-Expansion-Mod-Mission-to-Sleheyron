void main()
{
    // Get the object with the tag "n_forceslayer".
    object oTarget1 = GetObjectByTag("p_vima_sunrider");
    
    object oTarget2 = GetObjectByTag("sle99_bar");

    // Make the creature play the draw weapon animation.
    // AssignCommand tells the creature to perform the action.
    AssignCommand(oTarget2, ActionPlayAnimation(ANIMATION_LOOPING_TALK_LAUGHING, 1.0, 4.0));
  //  AssignCommand (oPC, SetLightsaberPowered(oPC, 1, 1, 1));
    
   
    
}
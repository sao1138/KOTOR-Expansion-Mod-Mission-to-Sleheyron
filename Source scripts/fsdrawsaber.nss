void main()
{
    // Get the object with the tag "n_forceslayer".
    object oTarget = GetObjectByTag("forceslayer");
    
    object oDead = GetObjectByTag("Forcay");

    // Make the creature play the draw weapon animation.
    // AssignCommand tells the creature to perform the action.
   // AssignCommand(oTarget, ActionPlayAnimation(ANIMATION_LOOPING_READY, 1.0, 3.0));
  //  AssignCommand (oPC, SetLightsaberPowered(oPC, 1, 1, 1));
    
    AssignCommand (oTarget, SetLightsaberPowered(oTarget, 1, 1, 1));
  // PlaySound("cb_ls_powerup");
    
}
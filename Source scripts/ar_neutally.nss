

int StartingConditional()
{
    
    object oKath = OBJECT_SELF;
    
    object oPC = GetPCSpeaker();
    
  //  int iRepute = GetReputation(oKath, oPC);
    int iRepute = GetStandardFaction(oKath);
    
    if (iRepute == STANDARD_FACTION_NEUTRAL)     
    {   return TRUE;
    }
    return FALSE;
  
    
    
}

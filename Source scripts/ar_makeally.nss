

void main()
{
    
    object oKath = OBJECT_SELF;
    
    object oPC = GetPCSpeaker();
    
    int iRepute = GetReputation(oKath, oPC);
    
    
    ChangeToStandardFaction(oKath, STANDARD_FACTION_FRIENDLY_1);
  
    
    
}

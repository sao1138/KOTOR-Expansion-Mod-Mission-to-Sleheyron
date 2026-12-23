void StartFSConversation(object oPC, object oFS)
{
    if (!GetIsInConversation(oFS))
    {
        AssignCommand(oPC, ActionStartConversation(oFS, "vima_meet", FALSE, FALSE));
    }
}

void main()
{
    object oPC = GetFirstPC();
    object oFS = GetObjectByTag("p_vima_sunrider");
    
    
    


    
    
    
  
    if (GetIsObjectValid(oPC) && GetIsObjectValid(oFS))
    {
        StartFSConversation(oPC, oFS);
        
        
            
    RemovePartyMember(0);
    RemovePartyMember(1);
    RemovePartyMember(2);
    RemovePartyMember(3);
        RemovePartyMember(4);
        RemovePartyMember(5);
        RemovePartyMember(6);
        RemovePartyMember(7);
        RemovePartyMember(8);
        RemovePartyMember(9);
    
   DestroyObject(GetObjectByTag("Bastila"));
     DestroyObject(GetObjectByTag("Cand"));
     DestroyObject(GetObjectByTag("Carth"));
     DestroyObject(GetObjectByTag("HK47"));
     DestroyObject(GetObjectByTag("Jolee"));
     DestroyObject(GetObjectByTag("Juhani"));
     DestroyObject(GetObjectByTag("Mission"));
     DestroyObject(GetObjectByTag("T3M4"));
     DestroyObject(GetObjectByTag("Zaalbar"));
        
    }
}
void StartFSConversation(object oPC, object oFS)
{
   
        AssignCommand(oPC, ActionStartConversation(oFS, "PazaakLord1", FALSE, FALSE));
    
}

void main()
{
    object oPC = GetFirstPC();
    object oFS = GetObjectByTag("slem_ithorian");

    if (GetIsObjectValid(oPC) && GetIsObjectValid(oFS))
    {
        StartFSConversation(oPC, oFS);
    }
}
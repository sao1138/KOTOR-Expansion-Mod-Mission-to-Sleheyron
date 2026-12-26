void StartFSConversation(object oPC, object oFS)
{
    if (!GetIsInConversation(oFS))
    {
        AssignCommand(oPC, ActionStartConversation(oFS, "vima_meet", FALSE, FALSE));
    }
}

void main()
{
    if (GetLoadFromSaveGame()) return;

    object oPC = GetFirstPC();
    object oFS = GetObjectByTag("p_vima_sunrider");

    if (GetIsObjectValid(oPC) && GetIsObjectValid(oFS))
    {
        StartFSConversation(oPC, oFS);

        int i;
        for (i = 0; i <= 9; i++)
        {
            RemovePartyMember(i);
        }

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

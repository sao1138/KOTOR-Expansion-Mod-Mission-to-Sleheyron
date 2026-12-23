void StartFSConversation(object oPC, object oFS)
{
    if (!GetIsInConversation(oFS))
    {
        AssignCommand(oPC, ActionStartConversation(oFS, "zaal_cry", FALSE, FALSE));
    }
}

void main()
{
    object oPC = GetFirstPC();
    object oFS = GetObjectByTag("Zaalbar");

    if (GetIsObjectValid(oPC) && GetIsObjectValid(oFS))
    {
        DelayCommand(4.0,StartFSConversation(oPC, oFS));
    }
}
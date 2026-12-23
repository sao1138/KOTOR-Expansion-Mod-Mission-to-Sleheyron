void StartFSConversation(object oPC, object oBloodaxe)
{
    if (!GetIsInConversation(oBloodaxe))
    {
        AssignCommand(oPC, ActionStartConversation(oBloodaxe, "the_beast", FALSE, FALSE));
    }
}

void main()
{
    object oPC = GetFirstPC();
    object oFS = GetObjectByTag("bow_giz");
    object oBloodaxe = GetObjectByTag("axe_giz");

    if (GetIsObjectValid(oPC) && GetIsObjectValid(oFS))
    {
        StartFSConversation(oPC, oBloodaxe);
    }
}
void StartFSConversation(object oPC, object oFS)
{
    if (!GetIsInConversation(oFS))
    {
        AssignCommand(oPC, ActionStartConversation(oFS, "", FALSE, FALSE));
    }
}

void main()
{
    object oPC = GetFirstPC();
    object oFS = GetObjectByTag("sle99_rhendihang");

    if (GetIsObjectValid(oPC) && GetIsObjectValid(oFS))
    {
        StartFSConversation(oPC, oFS);
    }
}
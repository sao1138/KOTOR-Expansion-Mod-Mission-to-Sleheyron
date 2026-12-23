void StartFSConversation(object oPC, object oFS)
{
    if (!GetIsInConversation(oFS))
    {
        AssignCommand(oPC, ActionStartConversation(oFS, "YV_talk", FALSE, FALSE));
    }
}

void main()
{
    object oPC = GetFirstPC();
    object oFS = GetObjectByTag("g_scarred");

    if (GetIsObjectValid(oPC) && GetIsObjectValid(oFS))
    {
        StartFSConversation(oPC, oFS);
    }
}

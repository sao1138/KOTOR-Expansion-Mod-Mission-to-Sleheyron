void StartFSConversation(object oPC, object oFS)
{
    if (!GetIsInConversation(oFS))
    {
        AssignCommand(oPC, ActionStartConversation(oFS, "FS_talk", FALSE, FALSE));
    }
}

void main()
{
    object oPC = GetFirstPC();
    object oFS = GetObjectByTag("forceslayer");

    if (GetIsObjectValid(oPC) && GetIsObjectValid(oFS))
    {
        StartFSConversation(oPC, oFS);
    }
}
void main()
{
    object oPC = GetPCSpeaker();
    object oKey = GetItemPossessedBy(oPC, "skeev_key");
    object oDaem = GetObjectByTag("Daem");

    if (GetIsObjectValid(oKey))
    {
        AssignCommand(oDaem, ActionStartConversation(oPC, "have_key", FALSE, CONVERSATION_TYPE_CINEMATIC, TRUE));
    }
}

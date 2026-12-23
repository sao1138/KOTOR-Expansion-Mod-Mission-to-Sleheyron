void main()
{
    object oPC = GetPCSpeaker(); // Get the player character speaking
    object oKey = GetItemPossessedBy(oPC, "skeev_key");
    object oDaem = GetObjectByTag("Daem"); // Assuming the NPC Daem has the tag "Daem"

    if (GetIsObjectValid(oKey))
    {
        // Player has the "skeev_key", start conversation with Daem
        AssignCommand(oPC, ActionStartConversation(oDaem, "have_key", FALSE, FALSE));
            }
   
}
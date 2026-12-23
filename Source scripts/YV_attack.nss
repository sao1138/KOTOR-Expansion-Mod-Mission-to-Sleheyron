void main()
{
    // Get the NPC object
    object oNPC = GetObjectByTag("YV"); 
    object oPlayer = GetPCSpeaker();
    

    // Make the NPC attack the player
    AssignCommand(oNPC, ActionAttack(oPlayer) ); 
}
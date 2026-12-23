void main()
{
    // Get the NPC object
    object oNPC = GetObjectByTag("ar_krayt"); 
    object oPlayer = GetPCSpeaker();
    
PlaySound("c_kraytdrg_atk1");
    // Make the NPC attack the player
    AssignCommand(oNPC, ActionAttack(oPlayer) ); 
}
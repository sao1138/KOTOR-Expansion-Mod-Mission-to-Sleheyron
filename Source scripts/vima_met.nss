void main()
{
    object oPC = GetPCSpeaker(); // Get the player character.
    SetGlobalBoolean("vima_met", 1); // Set the local integer variable.
   // Display a simple text message (for testing ONLY - REMOVE LATER).
   SendMessageToPC(oPC, "Test Script Firing!");
    
    }
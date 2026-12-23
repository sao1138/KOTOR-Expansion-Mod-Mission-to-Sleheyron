// DeNCS reported byte code does not match. Manual reconstruction. 100% binary match.

#include "k_inc_lev"

// Function to handle character switching and gear stripping
void SwitchPlayer(int nChar)
{
    SwitchPlayerCharacter(nChar);
    
    switch (nChar)
    {
        case NPC_HK_47:
            // Jail breaker is HK.
            break;
        case NPC_T3_M4:
            // This case now handles both T3 and Vima.
            // Jail breaker is T3 or Vima.
            break;
        case NPC_JUHANI:
            // Jail breaker is Juhani.
            break;
        case NPC_CANDEROUS:
            // Jail breaker is Canderous.
            LEV_StripCharacter(GetFirstPC(), GetObjectByTag("lev40_patgear", 0));
            break;
        default:
            // Jail breaker is Mission or Jolee.
            LEV_StripCharacter(GetFirstPC(), GetObjectByTag("lev40_ptylocker", 0));
            break;
    }
}

// Function to handle the player's jump action
void PlayerStart(object oWP)
{
    object oPC = GetFirstPC(); // Get the currently controlled PC after the switch.
    
    // Check if the character is valid before trying to jump
    if (GetIsObjectValid(oPC))
    {
        AssignCommand(oPC, ActionJumpToObject(oWP, FALSE));
    }
}

void main()
{
    object oStartWP;
    object oSelf = OBJECT_SELF;
    int nVimaRescueJournalEntry = GetJournalEntry("vima_rescue");
    int nSlequestJournalEntry = GetJournalEntry("slequest");
        int LevQuest = GetJournalEntry("lev_captured");
    
    int nLevEscape = GetGlobalNumber("lev_escape");
    
    string sLevCapResref = "levcap"; // Resref for the NPC to spawn.
    
    // Destroy the object the script is running from after a delay
    DelayCommand(10.0, DestroyObject(oSelf, 0.0, TRUE));

    // This variable will hold the character ID to switch to.
    int nCharToSwitchTo;

    // --- LOGIC TO DETERMINE CHARACTER ---
    // If slequest is >= 70 AND lev_escape is 2, it's Vima.
    if ((nSlequestJournalEntry >= 70) && (nLevEscape == 2))
    {
        nCharToSwitchTo = NPC_T3_M4; // This value represents Vima in this context.
    }
    else
    {
        switch (nLevEscape)
        {
            case 1:
                nCharToSwitchTo = NPC_MISSION;
                break;
            case 2:
                nCharToSwitchTo = NPC_T3_M4; // This value represents T3 here.
                break;
            case 3:
                nCharToSwitchTo = NPC_JOLEE;
                break;
            case 4:
                nCharToSwitchTo = NPC_CANDEROUS;
                break;
            case 5:
                nCharToSwitchTo = NPC_JUHANI;
                break;
            case 6:
                nCharToSwitchTo = NPC_HK_47;
                break;
            case 7:
                nCharToSwitchTo = NPC_T3_M4;
                break;
            default:
                nCharToSwitchTo = NPC_MISSION;
                break;
        }
    }
    
    // Switch the player character.
    SwitchPlayer(nCharToSwitchTo);

    // --- LOGIC TO DETERMINE WAYPOINT ---
//  if (LevQuest == 7)
 //   {
//        oStartWP = GetObjectByTag("lev40_wpescape1", 0);
 //   }
//  else    if (LevQuest == 3)
//    {
//        oStartWP = GetObjectByTag("lev40_wpescape3", 0); //Jolee rescuer bug fix?
//    }
//    else
//    {
        
       
        switch (LevQuest)
        {
            case 1:
                oStartWP = GetObjectByTag("lev40_wpescape1", 0);
                break;
            case 2:
                oStartWP = GetObjectByTag("lev40_wpescape2", 0);
                break;
            case 3:
                oStartWP = GetObjectByTag("lev40_wpescape3", 0);
                break;
            case 4:
                oStartWP = GetObjectByTag("lev40_wpescape4", 0);
                break;
            case 5:
                oStartWP = GetObjectByTag("lev40_wpescape5", 0);
                break;
            case 6:
                oStartWP = GetObjectByTag("lev40_wpescape6", 0);
                break;
            case 7:
                oStartWP = GetObjectByTag("lev40_wpescape1", 0);
                break;
            default:
                oStartWP = GetObjectByTag("lev40_wpescape1", 0);
                break;
        }
 //   }
    
    // Check if the waypoint is valid before proceeding
    if (GetIsObjectValid(oStartWP))
    {
        // --- LOGIC TO SPAWN NPC ---
        // This check must be after the player has been switched.
        // Get the newly switched player character.
        object oPlayerCharacter = GetFirstPC();
        
        // Use the journal entry check to determine if the player is Vima.
        if    ((nSlequestJournalEntry >= 70) && (nLevEscape == 2))
        {
            // Get the location of the waypoint.
            location lSpawnLocation = GetLocation(oStartWP);
            
            // Create the NPC at the player's destination.
            CreateObject(OBJECT_TYPE_CREATURE, sLevCapResref, lSpawnLocation, FALSE);
        }
        
        
        
        
        // Make the player jump to the waypoint.
        DelayCommand(0.2, PlayerStart(oStartWP));
        DelayCommand(0.2, SetGlobalFadeIn(0.0, 1.0));
    }
}
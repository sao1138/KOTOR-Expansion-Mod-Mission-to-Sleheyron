//////////////////////////////////////////////////////////////////////////////////
/*
	Fired by lev40_bast400.dlg in lev_m40aa (Leviathan Prison Block).
	
	This script fires on the second of two added nodes, spawning the party table
	versions of the party and then running them out towards the elevator. It also
	checks to see if Canderous, Mission, or Jolee are lacking clothes and equips
	them with some if so, since they all start naked if they are the chosen jail
	breaker.
	
	DP 2022-05-16																*/
//////////////////////////////////////////////////////////////////////////////////

#include "dp_inc_lev_ahod"

void main() {
	
	object oRunTo = GetObjectByTag("lev40_wpescape2", 0);
	int nPtyID = 1;
	location lDest = Location(Vector(52.37,78.27,9.00), 0.00);
	
	ActionPauseConversation();
	
	NoClicksFor(9.0);
	
	SetGlobalFadeIn(0.0, 1.0);
	
	// Spawn the party table versions of all available party members so they are back in their equipment.
	while (nPtyID < 9)
		{
			if (IsAvailableCreature(nPtyID) && nPtyID != NPC_CARTH)
				{
					UT_SpawnAvailableNPC(nPtyID, DP_GetFinalPartySpLoc(nPtyID));
				}
			
			nPtyID++;
		}
	
	// When Vima is occupying T3-M4's party slot, also spawn T3-M4 right behind Zaalbar.
	if (DP_IsVimaActive() && !GetIsObjectValid(GetObjectByTag("t3m4", 0)))
		{
			UT_CreateObject(OBJECT_TYPE_CREATURE, "dp_t3m4_levst", Location(Vector(20.04, 75.55, 9.00), 0.00));
		}
	
	// Safety check to catch naked jail breakers.
	DelayCommand(0.4, DP_PartyClothingCheck());
	
	// Run the party out into the main corridor.
	DelayCommand(0.6, DP_RunLevPartyUp(lDest, 0.7));
	
	DelayCommand(9.0, ActionResumeConversation());
}

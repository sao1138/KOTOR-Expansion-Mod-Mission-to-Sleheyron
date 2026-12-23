//////////////////////////////////////////////////////////////////////////////////
/*
	UserDefine for dp_lev40_slotblt.utp in lev_m40aa (Leviathan Prison Block).
	
	This is the OUD for an added invisible placeable (used to store the player's
	equipped gear). It spawns all available party members in the party cell (aside
	from Bastila, Carth, and the chosen jail breaker) after the torture cutscene.
	
	DP 2022-05-21																*/
//////////////////////////////////////////////////////////////////////////////////

#include "dp_inc_lev_ahod"

void main() {
	
	int nUser = GetUserDefinedEventNumber();

	if (nUser == 1001) // HEARTBEAT
		{

		}
	else if (nUser == 1002) // PERCEIVE
		{

		}
	else if (nUser == 1003) // END OF COMBAT
		{

		}
	else if (nUser == 1004) // ON DIALOGUE
		{

		}
	else if (nUser == 1005) // ATTACKED
		{

		}
	else if (nUser == 1006) // DAMAGED
		{

		}
	else if (nUser == 1007) // DEATH
		{

		}
	else if (nUser == 1008) // DISTURBED
		{

		}
	else if (nUser == 1009) // BLOCKED
		{

		}
	else if (nUser == 1010) // SPELL CAST AT
		{

		}
	else if (nUser == 2000)
		{
			int nJailBreaker = DP_GetJailBreakerID();
			
			// Destroy the vanilla Canderous inside the party jail, if present.
			if (nJailBreaker != NPC_CANDEROUS)
				{
					DestroyObject(GetObjectByTag("cand", 0), 0.0, TRUE);
				}
			
			// Spawn stunt versions of all the available party members in their cell, except the chosen jail breaker and Carth/Bastila.
			DelayCommand(1.0, DP_SpawnJailedParty(nJailBreaker));
		}
}

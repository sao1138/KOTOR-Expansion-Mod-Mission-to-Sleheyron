//////////////////////////////////////////////////////////////////////////////////
/*
	Fired by lev40_saul403.dlg in lev_m40aa (Leviathan Prison Block).
	
	This script fires on the exit node of the torture scene, switching the player
	to the chosen jail breaker. It has been given a minor tweak to delay the
	fade-in so that the transition is properly masked.
	
	DP 2022-06-12																*/
//////////////////////////////////////////////////////////////////////////////////

#include "dp_inc_lev_ahod"

void SwitchPlayer(int nChar) {
	
	SwitchPlayerCharacter(nChar);
	
	switch (nChar)
		{
			case 3:
				// Jail breaker is HK.
				break;
			case 7:
				// Jail breaker is T3.
				break;
			case 5:
				// Jail breaker is Juhani.
				break;
			case 1:
				// Jail breaker is Canderous.
				DP_StripEquipment(GetFirstPC(), GetObjectByTag("lev40_patgear", 0));
				break;
			default:
				// Jail breaker is Mission or Jolee.
				DP_StripEquipment(GetFirstPC(), GetObjectByTag("lev40_ptylocker", 0));
				break;
		}
	
	return;
}

void PlayerStart(object oWP) {
	
	switch (DP_LEV40_AHOD_JAIL_BREAKER)
		{
			case 1:
				SwitchPlayer(NPC_MISSION);
				break;
			case 2:
				SwitchPlayer(NPC_T3_M4);
				break;
			case 3:
				SwitchPlayer(NPC_JOLEE);
				break;
			case 4:
				SwitchPlayer(NPC_CANDEROUS);
				break;
			case 5:
				SwitchPlayer(NPC_JUHANI);
				break;
			case 6:
				SwitchPlayer(NPC_HK_47);
				break;
		}
	
	if (DP_IsVimaActive() && (DP_LEV40_AHOD_JAIL_BREAKER == 2 || GetJournalEntry("lev_captured") == 7))
		{
			location lVima = Location(Vector(137.14, 41.83, 3.00), 90.0);
			location lCap = Location(Vector(137.14, 43.63, 3.00), 270.0);
			CreateObject(OBJECT_TYPE_CREATURE, "levcap", lCap, FALSE);
			AssignCommand(GetFirstPC(), ActionJumpToLocation(lVima));
		}
	else
		{
			AssignCommand(GetFirstPC(), ActionJumpToObject(oWP, FALSE));
		}
}

void main() {
	
	NoClicksFor(1.0);
	
	SetGlobalFadeIn(1.0, 1.0);
	
	DelayCommand(0.2, PlayerStart(DP_GetJailBreakerStartWP()));
	
	DelayCommand(10.0, DestroyObject(OBJECT_SELF, 0.0, TRUE));
}

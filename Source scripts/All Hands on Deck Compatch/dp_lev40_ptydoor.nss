//////////////////////////////////////////////////////////////////////////////////
/*
	OnFailToOpen for lev_partycelldoo.utd in lev_m40aa (Leviathan Prison Block).
	
	This is an added OnFailToOpen for the door of the party's prison cell on the
	Leviathan. It has been changed to a forcefield and clicking on it prompts a
	few randomised barks from available party members inside.
	
	DP 2022-05-13																*/
//////////////////////////////////////////////////////////////////////////////////

#include "dp_inc_lev_ahod"

void main() {
	
	object oPC = GetFirstPC();
	object oT3 = GetObjectByTag("t3m4");
	object oHK = GetObjectByTag("hk47");
	object oZaal = GetObjectByTag("zaalbar");
	int nClicks = GetGlobalNumber("DP_LEV_PTY_DR_CLICK");
	int nRand = Random(3);
	
	// Track the number of times the player has clicked on the forcefield for an HK Easter egg response.
	nClicks++;
	SetGlobalNumber("DP_LEV_PTY_DR_CLICK", nClicks);
	
	// Create a custom DLG token for the chosen jail breaker's name.
	SetCustomToken(1864, DP_GetJailBreakerName());
	
	switch (nRand)
		{
			case 0:
				{
					// If T3 is in the party cell and hasn't barked already.
					if (GetIsObjectValid(oT3) && !GetLocalBoolean(oT3, 55))
						{
							SetLocalBoolean(oT3, 55, TRUE);
							
							AssignCommand(oT3, SetFacingPoint(GetPosition(oPC)));
							
							AssignCommand(oT3, ActionStartConversation(oPC, "dp_lev40_t3_bark", FALSE, CONVERSATION_TYPE_CINEMATIC, TRUE));
						}
					break;
				}
			case 1:
				{
					// If HK is not the jail breaker and in the party cell.
					if (DP_LEV40_AHOD_JAIL_BREAKER != 6 && GetIsObjectValid(oHK))
						{
							AssignCommand(oHK, ActionStartConversation(oPC, "dp_lev40_hk_bark", FALSE, CONVERSATION_TYPE_CINEMATIC, TRUE));
						}
					break;
				}
			case 2:
				{
					// If Zaalbar is in the party cell.
					if (GetIsObjectValid(oZaal) && !GetLocalBoolean(oZaal, 55))
						{
							SetLocalBoolean(oZaal, 55, TRUE);
							
							AssignCommand(oZaal, ActionStartConversation(oPC, "dp_lev40_zl_bark", FALSE, CONVERSATION_TYPE_CINEMATIC, TRUE));
						}
					break;
				}
		}
}

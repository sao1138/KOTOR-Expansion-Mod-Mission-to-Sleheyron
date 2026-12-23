//////////////////////////////////////////////////////////////////////////////////
/*
	Include functions for use in lev_m40aa (Leviathan Prison Block).
	
	This is a set of include functions for the various scripts used throughout
	the All Hands on Deck mod.
	
	Makes use of the K1 Community Patch's include functions. See:
	https://github.com/KOTORCommunityPatches/K1_Community_Patch/blob/master/Source/cp_inc_k1.nss
	
	DP 2022-05-16																*/
//////////////////////////////////////////////////////////////////////////////////

#include "cp_inc_k1"

int DP_LEV40_AHOD_JAIL_BREAKER = GetGlobalNumber("Lev_Escape");

int DP_IsVimaActive() {
	return (GetJournalEntry("slequest") >= 70);
}

string DP_GetPtyTag(int nPtyID) {
	if (nPtyID == NPC_T3_M4 && DP_IsVimaActive()) {
		return "p_vimasunrider";
	}
	return CP_NPCToTag(nPtyID);
}


// Returns the name of the chosen jail breaker party member as a string.
string DP_GetJailBreakerName();

// Returns the party table ID number for the chosen jail breaker.
int DP_GetJailBreakerID();

// Returns the spawn location for the chosen jail breaker during the post-escape cutscene.
location DP_GetJailBreakerLoc();

// Returns the spawn locations outside the equipment room for final part of the escape cutscene.
location DP_GetFinalPartySpLoc(int nPtyID);

// Returns the starting waypoint for the chosen jail breaker.
object DP_GetJailBreakerStartWP();

// Returns the player item (if any) for the specified equipment slot unequipped and stored when first entering the Leviathan.
object DP_PCGearInvSlot(int nSlot);

// Strips off the specified character's equipped gear and stores it in the specified container. Modified version of LEV_StripCharacter from k_inc_lev.
void DP_StripEquipment(object oNPC, object oGive);

// Spawns all available non-jail breaker party members inside the party cell.
void DP_SpawnJailedParty(int nJailBreaker);

// Switches the player character to the chosen jail breaker after the torture cutscene, stripping equipped gear if appropriate.
void DP_SwitchAndStripJB(int nChar);

// Jumps the chosen jail breaker to the starting point for their initial scene post-switch.
void DP_JumpJailBreaker(int nNPC);

// Runs all available party members inside the party jail outside during the post-escape cutscene. 
void DP_RunJailedParty(float fInc);

// Runs all available party members to the specified location in ascending party table ID order, with the specified delay between members.
void DP_RunLevPartyUp(location lDest, float fInc);

// Runs all available party members to the specified location in descending party table ID order, with the specified delay between members.
void DP_RunLevPartyDown(location lDest, float fInc);

// Checks Canderous, Mission, and Jolee to make sure they are clothed after exiting the equipment room.
void DP_PartyClothingCheck();

// Destroys all party members (except Bastila and Carth) at the end of the escape cutscene.
void DP_DestroyLevParty();

// Spawns the specified party member at the specified location and adds them to the active party.
void DP_SpawnAndAddNPC(int nNPC, location lSpwn);

// Re-equips all the player items that were unequipped and stored at the start of the Leviathan module.
void DP_EquipPCGear();

// Returns all the items from the party inventory that were confiscated at the start of the Leviathan jail sequence and put in the equipment room locker.
void DP_ReturnPartyInventory();

// Strips off the player's equipped gear and stores it in slot-specific containers for re-equipping at the end of the escape cutscene.
void DP_PlayerInitialStrip();



string DP_GetJailBreakerName() {
	
	string sNPC = "";
	
	switch (DP_LEV40_AHOD_JAIL_BREAKER)
		{
			case 1:
				sNPC = "Mission";
				break;
			case 2:
				if (DP_IsVimaActive())
					sNPC = "Vima";
				else
					sNPC = "T3-M4";
				break;
			case 3:
				sNPC = "Jolee";
				break;
			case 4:
				sNPC = "Canderous";
				break;
			case 5:
				sNPC = "Juhani";
				break;
			case 6:
				sNPC = "HK-47";
				break;
		}
	
	return sNPC;
}


int DP_GetJailBreakerID() {
	
	int nNPC;
	
	switch (DP_LEV40_AHOD_JAIL_BREAKER)
		{
			case 1:
				nNPC = NPC_MISSION;
				break;
			case 2:
				nNPC = NPC_T3_M4;
				break;
			case 3:
				nNPC = NPC_JOLEE;
				break;
			case 4:
				nNPC = NPC_CANDEROUS;
				break;
			case 5:
				nNPC = NPC_JUHANI;
				break;
			case 6:
				nNPC = NPC_HK_47;
				break;
		}
	
	return nNPC;
}


location DP_GetJailBreakerLoc() {
	
	location lCANDEROUS = Location(Vector(22.88,55.73,9.00), -90.00);
	location lMISSION = Location(Vector(26.49,53.63,9.00), 241.86);
	location lT3 = Location(Vector(21.35,59.55,9.00), -81.60);
	location lJOLEE = Location(Vector(25.39,55.55,9.00), 260.00);
	location lHK = Location(Vector(20.39,54.49,9.00), -50.87);
	location lJUHANI = Location(Vector(20.64,57.10,9.00), -41.02);
	location lNPC;
	
	switch (DP_LEV40_AHOD_JAIL_BREAKER)
		{
			case 1:
				lNPC = lMISSION;
				break;
			case 2:
				lNPC = lT3;
				break;
			case 3:
				lNPC = lJOLEE;
				break;
			case 4:
				lNPC = lCANDEROUS;
				break;
			case 5:
				lNPC = lJUHANI;
				break;
			case 6:
				lNPC = lHK;
				break;
		}
	
	return lNPC;
}


location DP_GetFinalPartySpLoc(int nPtyID) {
	
	location lNPC;
	
	switch (nPtyID)
		{
			case 1:
				lNPC = Location(Vector(21.99,70.56,9.00), 0.00);
				break;
			case 3:
				lNPC = Location(Vector(21.99,72.25,9.00), 0.00);
				break;
			case 4:
				lNPC = Location(Vector(21.99,73.92,9.00), 0.00);
				break;
			case 5:
				lNPC = Location(Vector(21.99,75.58,9.00), 0.00);
				break;
			case 6:
				lNPC = Location(Vector(20.04,70.53,9.00), 0.00);
				break;
			case 7:
				lNPC = Location(Vector(20.04,72.17,9.00), 0.00);
				break;
			case 8:
				lNPC = Location(Vector(20.04,73.88,9.00), 0.00);
				break;
		}
	
	return lNPC;
}


object DP_GetJailBreakerStartWP() {
	
	object oStartWP;
	
	switch (DP_LEV40_AHOD_JAIL_BREAKER)
		{
			case 1:
				oStartWP = GetObjectByTag("lev40_wpescape1", 0);
				break;
			case 2:
				if (DP_IsVimaActive() || GetJournalEntry("lev_captured") == 7)
					oStartWP = GetObjectByTag("lev40_wpescape1", 0);
				else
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
		}
	
	return oStartWP;
}


object DP_PCGearInvSlot(int nSlot) {
	
	object oSlot;
	
	switch (nSlot)
		{
			case 0:
				oSlot = GetFirstItemInInventory(GetObjectByTag("lev40_headslot", 0));
				break;
			case 1:
				oSlot = GetFirstItemInInventory(GetObjectByTag("lev40_bodyslot", 0));
				break;
			case 3:
				oSlot = GetFirstItemInInventory(GetObjectByTag("dp_lev40_gloveslot", 0));
				break;
			case 4:
				oSlot = GetFirstItemInInventory(GetObjectByTag("lev40_rhandslot", 0));
				break;
			case 5:
				oSlot = GetFirstItemInInventory(GetObjectByTag("lev40_lhandslot", 0));
				break;
			case 7:
				oSlot = GetFirstItemInInventory(GetObjectByTag("dp_lev40_lshieldslot", 0));
				break;
			case 8:
				oSlot = GetFirstItemInInventory(GetObjectByTag("dp_lev40_rshieldslot", 0));
				break;
			case 9:
				oSlot = GetFirstItemInInventory(GetObjectByTag("dp_lev40_implantslot", 0));
				break;
			case 10:
				oSlot = GetFirstItemInInventory(GetObjectByTag("dp_lev40_beltslot", 0));
				break;
			default:
				oSlot = OBJECT_INVALID;
				break;
		}
	
	return oSlot;
}


void DP_StripEquipment(object oNPC, object oGive) {

	object oItem;
	object oInvItem;
	int nSlot = 10;
	
	while (nSlot >= 0)
		{
			oItem = GetItemInSlot(nSlot, oNPC);
			
			if (GetIsObjectValid(oItem))
				{
					GiveItem(oItem, oGive);
				}
			
			nSlot--;
		}
	
	oInvItem = GetFirstItemInInventory(oNPC);
	
	while (GetIsObjectValid(oItem))
		{
			// Add a delay to prevent premature termination of the loop halfway through the inventory's contents.
			DelayCommand(0.2, GiveItem(oItem, oGive));
			
			oItem = GetNextItemInInventory(oNPC);
		}
}


void DP_SpawnJailedParty(int nJailBreaker) {
	
	string sPtyTag;
	string sTagLwr;
	int nPtyID = 8;
	
	while (nPtyID > 0)
		{
			if (IsAvailableCreature(nPtyID) && nPtyID != NPC_CARTH && nPtyID != nJailBreaker)
				{
					if (nPtyID == NPC_T3_M4 && DP_IsVimaActive())
						{
							if (!GetIsObjectValid(GetObjectByTag("p_vimasunrider")))
								{
									UT_SpawnAvailableNPC(NPC_T3_M4, Location(Vector(14.20, 58.00, 9.00), 0.00));
									object oVima = GetObjectByTag("p_vimasunrider");
									ChangeToStandardFaction(oVima, STANDARD_FACTION_NEUTRAL);
								}
						}
					else
						{
							sPtyTag = DP_GetPtyTag(nPtyID);
							sTagLwr = GetStringLowerCase(sPtyTag);
							
							if (!GetIsObjectValid(GetObjectByTag(sPtyTag)))
								{
									UT_CreateObject(OBJECT_TYPE_CREATURE, "dp_" + sTagLwr + "_levst", GetLocation(GetWaypointByTag("lev40_sp" + sTagLwr + "cell")));
								}
						}
				}
			
			nPtyID--;
		}
	
	// When Vima is occupying T3-M4's party slot, also spawn T3-M4 in the detention cell.
	if (DP_IsVimaActive() && !GetIsObjectValid(GetObjectByTag("t3m4")))
		{
			UT_CreateObject(OBJECT_TYPE_CREATURE, "dp_t3m4_levst", GetLocation(GetWaypointByTag("lev40_spt3m4cell")));
		}
}


void DP_SwitchAndStripJB(int nChar) {
	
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
				// Jail breaker is Canderous. Strip his equipment and put it in the patient gear container in the medbay.
				DP_StripEquipment(GetFirstPC(), GetObjectByTag("lev40_patgear", 0));
				break;
			default:
				// Jail breaker is Mission or Jolee. Strip their gear and put it in the party locker in the brig.
				DP_StripEquipment(GetFirstPC(), GetObjectByTag("lev40_ptylocker", 0));
				break;
		}
	
	return;
}


void DP_JumpJailBreaker(int nNPC) {
	
	object oStartWP;
	
	switch (nNPC)
		{
			case 1:
				DP_SwitchAndStripJB(NPC_MISSION);
				oStartWP = GetObjectByTag("lev40_wpescape1", 0);
				break;
			case 2:
				DP_SwitchAndStripJB(NPC_T3_M4);
				oStartWP = GetObjectByTag("lev40_wpescape2", 0);
				break;
			case 3:
				DP_SwitchAndStripJB(NPC_JOLEE);
				oStartWP = GetObjectByTag("lev40_wpescape3", 0);
				break;
			case 4:
				DP_SwitchAndStripJB(NPC_CANDEROUS);
				oStartWP = GetObjectByTag("lev40_wpescape4", 0);
				break;
			case 5:
				DP_SwitchAndStripJB(NPC_JUHANI);
				oStartWP = GetObjectByTag("lev40_wpescape5", 0);
				break;
			case 6:
				DP_SwitchAndStripJB(NPC_HK_47);
				oStartWP = GetObjectByTag("lev40_wpescape6", 0);
				break;
		}
	
	AssignCommand(GetFirstPC(), ActionJumpToObject(oStartWP, FALSE));
}


void DP_RunJailedParty(float fInc) {
	
	object oCand = GetObjectByTag("cand", 0);
	object oHK = GetObjectByTag("hk47", 0);
	object oJol = GetObjectByTag("jolee", 0);
	object oJuh = GetObjectByTag("juhani", 0);
	object oMiss = GetObjectByTag("mission", 0);
	object oT3 = GetObjectByTag(DP_GetPtyTag(NPC_T3_M4), 0);
	object oZaal = GetObjectByTag("zaalbar", 0);
	vector vFace = GetPosition(GetObjectByTag("bastila", 0));
	location lCANDEROUS = Location(Vector(22.88,55.73,9.00), -90.00);
	location lMISSION = Location(Vector(26.49,53.63,9.00), 241.86);
	location lZAALBAR = Location(Vector(23.52,58.88,9.00), 267.60);
	location lT3 = Location(Vector(21.35,59.55,9.00), -81.60);
	location lJOLEE = Location(Vector(25.39,55.55,9.00), 260.00);
	location lHK = Location(Vector(20.39,54.49,9.00), -50.87);
	location lJUHANI = Location(Vector(20.64,57.10,9.00), -41.02);
	float fDelay = 0.0;
	
	if (DP_GetJailBreakerID() != NPC_MISSION)
		{
			DelayCommand(fDelay, AssignCommand(oMiss, ActionMoveToLocation(lMISSION, TRUE)));
			DelayCommand(fDelay + 0.25, AssignCommand(oMiss, ActionDoCommand(SetFacingPoint(vFace))));
			
			fDelay += fInc;
		}
	
	if (DP_GetJailBreakerID() != NPC_JOLEE && GetIsObjectValid(oJol))
		{
			DelayCommand(fDelay, AssignCommand(oJol, ActionMoveToLocation(lJOLEE, TRUE)));
			DelayCommand(fDelay + 0.25, AssignCommand(oJol, ActionDoCommand(SetFacingPoint(vFace))));
			
			fDelay += fInc;
		}
	
	if (DP_GetJailBreakerID() != NPC_HK_47 && GetIsObjectValid(oHK))
		{
			DelayCommand(fDelay, AssignCommand(oHK, ActionMoveToLocation(lHK, TRUE)));
			DelayCommand(fDelay + 0.25, AssignCommand(oHK, ActionDoCommand(SetFacingPoint(vFace))));
			
			fDelay += fInc;
		}
		
	if (DP_GetJailBreakerID() != NPC_CANDEROUS)
		{
			DelayCommand(fDelay, AssignCommand(oCand, ActionMoveToLocation(lCANDEROUS, TRUE)));
			DelayCommand(fDelay + 0.25, AssignCommand(oCand, ActionDoCommand(SetFacingPoint(vFace))));
			
			fDelay += fInc;
		}
	
	if (GetIsObjectValid(oZaal))
		{
			DelayCommand(fDelay, AssignCommand(oZaal, ActionMoveToLocation(lZAALBAR, TRUE)));
			DelayCommand(fDelay + 0.25, AssignCommand(oZaal, ActionDoCommand(SetFacingPoint(vFace))));
			
			fDelay += fInc;
		}
	
	if (DP_GetJailBreakerID() != NPC_JUHANI && GetIsObjectValid(oJuh))
		{
			DelayCommand(fDelay, AssignCommand(oJuh, ActionMoveToLocation(lJUHANI, TRUE)));
			DelayCommand(fDelay + 0.25, AssignCommand(oJuh, ActionDoCommand(SetFacingPoint(vFace))));
			
			fDelay += fInc;
		}
		
	if (DP_GetJailBreakerID() != NPC_T3_M4)
		{
			DelayCommand(fDelay + 1.5, AssignCommand(oT3, ActionMoveToLocation(lT3, TRUE)));
			DelayCommand(fDelay + 1.75, AssignCommand(oT3, ActionDoCommand(SetFacingPoint(vFace))));
		}
	
	if (DP_IsVimaActive())
		{
			object oRealT3 = GetObjectByTag("t3m4", 0);
			location lRealT3 = Location(Vector(22.60, 60.50, 9.00), -81.60);
			if (GetIsObjectValid(oRealT3))
				{
					DelayCommand(fDelay + 1.8, AssignCommand(oRealT3, ActionMoveToLocation(lRealT3, TRUE)));
					DelayCommand(fDelay + 2.05, AssignCommand(oRealT3, ActionDoCommand(SetFacingPoint(vFace))));
				}
		}
}


void DP_RunLevPartyUp(location lDest, float fInc) {
	
	object oNPC;
	float fDelay = 0.0;
	int nPtyID = 1;
	string sPtyTag;
	
	while (nPtyID < 9)
		{
			sPtyTag = DP_GetPtyTag(nPtyID);
			oNPC = GetObjectByTag(sPtyTag);
			
			if (GetIsObjectValid(oNPC) && nPtyID != NPC_CARTH)
				{
					DelayCommand(fDelay, AssignCommand(oNPC, ActionForceMoveToLocation(lDest, TRUE, 30.0)));
					
					fDelay += fInc;
				}
			
			nPtyID++;
		}
	
	// Run T3-M4 out right behind Zaalbar when Vima is occupying his party slot.
	if (DP_IsVimaActive())
		{
			object oRealT3 = GetObjectByTag("t3m4", 0);
			if (GetIsObjectValid(oRealT3))
				{
					DelayCommand(fDelay, AssignCommand(oRealT3, ActionForceMoveToLocation(lDest, TRUE, 30.0)));
				}
		}
}


void DP_RunLevPartyDown(location lDest, float fInc) {
	
	object oNPC;
	float fDelay = 0.0;
	int nPtyID = 8;
	string sPtyTag;
	
	while (nPtyID > 0)
		{
			sPtyTag = DP_GetPtyTag(nPtyID);
			oNPC = GetObjectByTag(sPtyTag);
			
			if (GetIsObjectValid(oNPC) && nPtyID != NPC_CARTH)
				{
					DelayCommand(fDelay, AssignCommand(oNPC, ActionForceMoveToLocation(lDest, TRUE, 30.0)));
					
					fDelay += fInc;
				}
			
			nPtyID--;
		}
	
	if (DP_IsVimaActive())
		{
			object oRealT3 = GetObjectByTag("t3m4", 0);
			if (GetIsObjectValid(oRealT3))
				{
					DelayCommand(fDelay, AssignCommand(oRealT3, ActionForceMoveToLocation(lDest, TRUE, 30.0)));
				}
		}
}


void DP_PartyClothingCheck() {
	
	object oCand = GetObjectByTag("cand", 0);
	object oJol = GetObjectByTag("jolee", 0);
	object oMiss = GetObjectByTag("mission", 0);
	object oArmour;
	object oClothes;
	
	if (GetIsObjectValid(oCand))
		{
			oArmour = GetItemInSlot(INVENTORY_SLOT_BODY, oCand);
			
			if (!GetIsObjectValid(oArmour))
				{
					oClothes = CreateItemOnObject("g_a_clothes01", oCand);
					
					AssignCommand(oCand, ActionEquipItem(oClothes, INVENTORY_SLOT_BODY, TRUE));
				}
		}
	
	if (GetIsObjectValid(oMiss))
		{
			oArmour = GetItemInSlot(INVENTORY_SLOT_BODY, oMiss);
			
			if (!GetIsObjectValid(oArmour))
				{
					oClothes = CreateItemOnObject("g_a_clothes01", oMiss);
					
					AssignCommand(oMiss, ActionEquipItem(oClothes, INVENTORY_SLOT_BODY, TRUE));
				}
		}
	
	if (GetIsObjectValid(oJol))
		{
			oArmour = GetItemInSlot(INVENTORY_SLOT_BODY, oJol);
			
			if (!GetIsObjectValid(oArmour))
				{
					oClothes = CreateItemOnObject("g_a_clothes01", oJol);
					
					AssignCommand(oJol, ActionEquipItem(oClothes, INVENTORY_SLOT_BODY, TRUE));
				}
		}
}


void DP_DestroyLevParty() {
	
	object oNPC;
	int nPtyID = 8;
	string sPtyTag;
	
	while (nPtyID > 0)
		{
			sPtyTag = DP_GetPtyTag(nPtyID);
			oNPC = GetObjectByTag(sPtyTag);
			
			if (GetIsObjectValid(oNPC) && nPtyID != NPC_CARTH)
				{
					DestroyObject(oNPC, 0.0, TRUE);
				}
			
			nPtyID--;
		}
	
	if (DP_IsVimaActive())
		{
			object oRealT3 = GetObjectByTag("t3m4", 0);
			if (GetIsObjectValid(oRealT3))
				{
					DestroyObject(oRealT3, 0.0, TRUE);
				}
		}
}


void DP_SpawnAndAddNPC(int nNPC, location lSpwn) {
	
	object oPC = GetFirstPC();
	
	UT_SpawnAvailableNPC(nNPC, lSpwn);
	
	object oNPC = GetObjectByTag(DP_GetPtyTag(nNPC));
	
	AddPartyMember(nNPC, oNPC);
	
	DelayCommand(0.5, AssignCommand(oNPC, SetFacingPoint(GetPosition(oPC))));
	DelayCommand(0.6, AssignCommand(oNPC, ActionPlayAnimation(ANIMATION_LOOPING_LISTEN, 1.0, 0.2)));
}


void DP_EquipPCGear() {
	
	object oPC = GetFirstPC();
	object oLckr = GetObjectByTag("lev40_ptylocker", 0);
	object oSlot;
	int nSlot = 0;
	
	while (nSlot < 11)
		{
			oSlot = DP_PCGearInvSlot(nSlot);
			
			if (GetIsObjectValid(oSlot))
				{
					string sTag = GetTag(oSlot);
					
					GiveItem(oSlot, oPC);
					
					AssignCommand(oPC, ActionEquipItem(GetItemPossessedBy(oPC, sTag), nSlot, TRUE));
				}
			
			nSlot++;
		}
}


void DP_ReturnPartyInventory() {
	
	object oLckr = GetObjectByTag("lev40_ptylocker", 0);
	object oItem;
	
	oItem = GetFirstItemInInventory(oLckr);
	
	while (GetIsObjectValid(oItem))
		{
			// Add a delay to prevent premature termination of the loop halfway through the inventory's contents.
			DelayCommand(0.2, GiveItem(oItem, GetFirstPC()));
			
			oItem = GetNextItemInInventory(oLckr);
		}
}


void DP_PlayerInitialStrip() {
	
	object oPC = GetFirstPC();
	object oHead = GetItemInSlot(INVENTORY_SLOT_HEAD, oPC);
	object oTorso = GetItemInSlot(INVENTORY_SLOT_BODY, oPC);
	object oGloves = GetItemInSlot(INVENTORY_SLOT_HANDS, oPC);
	object oRWeap = GetItemInSlot(INVENTORY_SLOT_RIGHTWEAPON, oPC);
	object oLWeap = GetItemInSlot(INVENTORY_SLOT_LEFTWEAPON, oPC);
	object oLShield = GetItemInSlot(INVENTORY_SLOT_LEFTARM, oPC);
	object oRShield = GetItemInSlot(INVENTORY_SLOT_RIGHTARM, oPC);
	object oImplant = GetItemInSlot(INVENTORY_SLOT_IMPLANT, oPC);
	object oBelt = GetItemInSlot(INVENTORY_SLOT_BELT, oPC);
	object oHeadCnt = GetObjectByTag("lev40_headslot", 0);
	object oTorsoCnt = GetObjectByTag("lev40_bodyslot", 0);
	object oGlvCnt = GetObjectByTag("dp_lev40_gloveslot", 0);
	object oWeapRCnt = GetObjectByTag("lev40_rhandslot", 0);
	object oWeapLCnt = GetObjectByTag("lev40_lhandslot", 0);
	object oShldLCnt = GetObjectByTag("dp_lev40_lshieldslot", 0);
	object oShldRCnt = GetObjectByTag("dp_lev40_rshieldslot", 0);
	object oImpCnt = GetObjectByTag("dp_lev40_implantslot", 0);
	object oBeltCnt = GetObjectByTag("dp_lev40_beltslot", 0);
	
	
  if (GetIsObjectValid(oHead))
		{
			GiveItem(oHead, oHeadCnt);
		}
	
  if (GetIsObjectValid(oTorso))
		{
			GiveItem(oTorso, oTorsoCnt);
		}
	
  if (GetIsObjectValid(oGloves))
		{
			GiveItem(oGloves, oGlvCnt);
		}
	
  if (GetIsObjectValid(oLWeap))
		{
			GiveItem(oLWeap, oWeapLCnt);
		}
	
  if (GetIsObjectValid(oRWeap))
		{
			GiveItem(oRWeap, oWeapRCnt);
		}
	
  if (GetIsObjectValid(oLShield))
		{
			GiveItem(oLShield, oShldLCnt);
		}
	
  if (GetIsObjectValid(oRShield))
		{
			GiveItem(oRShield, oShldRCnt);
		}
	
  if (GetIsObjectValid(oImplant))
		{
			GiveItem(oImplant, oImpCnt);
		}
	
  if (GetIsObjectValid(oBelt))
		{
			GiveItem(oBelt, oBeltCnt);
		}
}


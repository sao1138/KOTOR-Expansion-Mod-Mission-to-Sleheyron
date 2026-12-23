////////////////////////////////////////////////////////////////////////////////
/*	Brotherhood of Shadow: Solomon's Revenge + KOTOR Community Patch
	
	Merged Module OnEnter script for tat_m17aa (Tatooine Anchorhead).
	Combines BoSSR's Daemon Drexl meeting spawn & RedHawke Jawa Shop check with
	K1CP's Anchorhead OnEnter (Sand People disguise removal & Xor ambush fix). */
////////////////////////////////////////////////////////////////////////////////

#include "k_inc_tat"

void main() {
	// --- BoSSR: Spawn Daemon Drexl and his cronies during the meeting ---
	if ((GetGlobalNumber("Tar_Gelrood") == 36) && (GetIsObjectValid(GetObjectByTag("daemon")) == FALSE)) {
		CreateObject(OBJECT_TYPE_CREATURE, "daemon", Location(Vector(151.32, 90.75, 3.75), 270.0));
		DelayCommand(2.0, ExecuteScript("add_mask", GetModule()));
	}

	if ((GetGlobalNumber("Tar_Gelrood") == 36) && (GetIsObjectValid(GetObjectByTag("daemonthug01")) == FALSE)) {
		CreateObject(OBJECT_TYPE_CREATURE, "daemonthug01", Location(Vector(156.89, 75.26, 3.75), 180.0));
	}

	if ((GetGlobalNumber("Tar_Gelrood") == 36) && (GetIsObjectValid(GetObjectByTag("daemonthug02")) == FALSE)) {
		CreateObject(OBJECT_TYPE_CREATURE, "daemonthug02", Location(Vector(148.63, 96.21, 3.75), 270.0));
	}

	if ((GetGlobalNumber("Tar_Gelrood") == 36) && (GetIsObjectValid(GetObjectByTag("daemonthug03")) == FALSE)) {
		CreateObject(OBJECT_TYPE_CREATURE, "daemonthug03", Location(Vector(159.26, 86.44, 3.75), 270.0));
	}

	if ((GetGlobalNumber("Tar_Gelrood") == 36) && (GetIsObjectValid(GetObjectByTag("daemonthug04")) == FALSE)) {
		CreateObject(OBJECT_TYPE_CREATURE, "daemonthug04", Location(Vector(145.80, 80.55, 3.75), 360.0));
	}

	if ((GetGlobalNumber("Tar_Gelrood") == 36) && (GetIsObjectValid(GetObjectByTag("daemondroid01")) == FALSE)) {
		CreateObject(OBJECT_TYPE_CREATURE, "daemondroid01", Location(Vector(153.53, 92.27, 3.75), 270.0));
	}

	if ((GetGlobalNumber("Tar_Gelrood") == 36) && (GetIsObjectValid(GetObjectByTag("daemondroid02")) == FALSE)) {
		CreateObject(OBJECT_TYPE_CREATURE, "daemondroid02", Location(Vector(148.44, 92.16, 3.75), 270.0));
	}

	object oEntering = GetEnteringObject();
	object JawaTest = GetObjectByTag("rh_jawa_69");

	if (GetIsPC(oEntering)) {
		if (GetIsObjectValid(JawaTest) == FALSE) {
			ExecuteScript("rhshopspawn", OBJECT_SELF);
		}
	}

	// --- K1CP + Vanilla: Anchorhead OnEnter ---
	object oPC = GetFirstPC();
	object oSandFaction = GetObjectByTag("tat18_tuskanfac", 0);

	if (IsObjectPartyMember(oEntering) == TRUE) {
		if (GetGlobalBoolean("tat_TuskenSuit") == TRUE) {
			AdjustReputation(oPC, oSandFaction, (-50));
			SetGlobalBoolean("tat_TuskenSuit", FALSE);
		}

		if (GetGlobalBoolean("K_MESS_JUHANI") == TRUE) {
			if (GetGlobalNumber("K_XOR_AMBUSH") < 1) {
				SetGlobalNumber("K_XOR_AMBUSH", 1);
				SetGlobalBoolean("K_XOR_AMBUSH_FIX", TRUE);
			}
		}

		DelayCommand(0.1, RemoveSandpeopleDisguise());
		RevealMap();
	}
}

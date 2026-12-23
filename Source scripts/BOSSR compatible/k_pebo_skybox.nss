////////////////////////////////////////////////////////////////////////////////
/*	Brotherhood of Shadow: Solomon's Revenge + Sleheyron 3.6
	
	Merged Area OnEnter script for ebo_m12aa (Ebon Hawk).
	Combines BoSSR's party selectability & bos_ebovis vision transition with
	vanilla + Sleheyron's Ebon Hawk skybox (ebo_slesky) and x_t3m4 spawn.     */
////////////////////////////////////////////////////////////////////////////////

#include "k_inc_stunt"
#include "k_inc_utility"

void DestroyOldVimas() {
	int nIdx = 0;
	object oDup = GetObjectByTag("p_vimasunrider", nIdx);
	while (GetIsObjectValid(oDup)) {
		DestroyObject(oDup, 0.0, TRUE);
		oDup = GetObjectByTag("p_vimasunrider", ++nIdx);
	}
}

void main() {
	// Clean up any pre-existing p_vimasunrider at 0.2s (matching k_pebn_pophawk's DestroyParty timing)
	// before k_pebn_pophawk respawns slot 7 at 0.5s, avoiding any need to override k_pebn_pophawk.ncs.
	if (GetEnteringObject() == GetFirstPC()) {
		DelayCommand(0.2, DestroyOldVimas());
	}

	// --- BoSSR: Party selectability & bos_ebovis vision transition ---
	int nTest = GetGlobalNumber("TAR_CALOBARFIGHT");
	int nTest2 = GetGlobalNumber("Tar_ZelkaRm");
	object oPC = GetFirstPC();

	if ((oPC == GetEnteringObject()) && (nTest == 50)) {
		SetNPCSelectability(0, 1);
		SetNPCSelectability(1, 1);
		SetNPCSelectability(2, 1);
		SetNPCSelectability(3, 1);
		SetNPCSelectability(4, 1);
		SetNPCSelectability(5, 1);
		SetNPCSelectability(6, 1);
		SetNPCSelectability(7, 1);
		SetNPCSelectability(8, 1);
	}

	if ((oPC == GetEnteringObject()) && (nTest2 == 30)) {
		StartNewModule("bos_ebovis");
	}

	// --- Vanilla + Sleheyron: Ebon Hawk skybox (ebo_slesky) & x_t3m4 spawn ---
	ST_SetEbonHawkSkyBox();

	object oSleSky = GetObjectByTag("ebo_slesky", 0);
	if (GetGlobalNumber("K_CURRENT_PLANET") == 60) {
		PlayRoomAnimation("m12aa_01q", ANIMATION_ROOM_SCRIPTLOOP09);
		if (GetIsObjectValid(oSleSky)) {
			DestroyObject(oSleSky, 0.0, FALSE, 0.0);
		}
		CreateObject(OBJECT_TYPE_PLACEABLE, "ebo_slesky", Location(Vector(52.7, 77.5, 1.8), 90.0), FALSE);
	} else {
		if (GetIsObjectValid(oSleSky)) {
			DestroyObject(oSleSky, 0.0, FALSE, 0.0);
		}
	}

	object t3 = GetObjectByTag("x_t3m4", 0);
	object oVima = GetObjectByTag("p_vimasunrider", 0);
	location lSpawn1 = Location(Vector(43.802971, 46.975723, 1.8), -120.529704);
	int nJournalEntry = GetJournalEntry("slequest");
	int nJournalEntry2 = GetJournalEntry("vima");

	if (!GetLoadFromSaveGame()) {
		if ((nJournalEntry >= 60) && (!GetIsObjectValid(t3))) {
			UT_CreateObject(OBJECT_TYPE_CREATURE, "x_t3m4", lSpawn1);
		}
	}

	if (nJournalEntry2 == 60) {
		if (GetIsObjectValid(oVima)) {
			DestroyObject(oVima, 0.0, FALSE, 0.0);
		}
		DelayCommand(0.6, DestroyObject(GetObjectByTag("p_vimasunrider", 0), 0.0, FALSE, 0.0));
	}
}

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

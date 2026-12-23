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
    if (GetEnteringObject() == GetFirstPC()) {
        DelayCommand(0.2, DestroyOldVimas());
    }

    ST_SetEbonHawkSkyBox();

    // k_pebn_pophawk already spawns Vima (slot 7) at pebn_t3m4 at 0.5s; only spawn x_T3M4 here.
    object oT3 = GetObjectByTag("x_t3m4", 0);
    location lSpawn1 = Location(Vector(48.91, 54.865, 1.8), 173.0);
    int nJournalEntry = GetJournalEntry("slequest");

    if ((nJournalEntry >= 60) && (!GetLoadFromSaveGame()) && (!GetIsObjectValid(oT3))) {
        UT_CreateObject(OBJECT_TYPE_CREATURE, "x_T3M4", lSpawn1);
    }
}

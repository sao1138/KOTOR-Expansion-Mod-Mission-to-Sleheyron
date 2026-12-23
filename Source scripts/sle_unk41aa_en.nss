//:: sle_unk41aa_en
// Runs on unk_m41aa module load (module.ifo Mod_OnModLoad) so Sleheyron does not
// override k_punk_41aa_en.ncs (preserving compatibility with Crashed Republic Cruiser).

void HandleUnk41aaVima() {
    int nIdx = 0;
    object oVima;

    if (GetJournalEntry("vima") == 60) {
        oVima = GetObjectByTag("p_vimasunrider", nIdx);
        while (GetIsObjectValid(oVima)) {
            DestroyObject(oVima, 0.0, TRUE);
            oVima = GetObjectByTag("p_vimasunrider", ++nIdx);
        }
        return;
    }

    if (GetJournalEntry("k_starforge") == 70) {
        object oPC = GetFirstPC();
        int bHasPartyVima = FALSE;

        oVima = GetObjectByTag("p_vimasunrider", nIdx);
        while (GetIsObjectValid(oVima)) {
            if (IsObjectPartyMember(oVima)) {
                bHasPartyVima = TRUE;
                AssignCommand(oVima, ActionJumpToObject(oPC));
            }
            oVima = GetObjectByTag("p_vimasunrider", ++nIdx);
        }

        nIdx = 0;
        oVima = GetObjectByTag("p_vimasunrider", nIdx);
        while (GetIsObjectValid(oVima)) {
            if (!IsObjectPartyMember(oVima)) {
                if (bHasPartyVima) {
                    DestroyObject(oVima, 0.0, TRUE);
                } else {
                    AssignCommand(oVima, ActionJumpToObject(oPC));
                }
            }
            oVima = GetObjectByTag("p_vimasunrider", ++nIdx);
        }
    }
}

void main() {
    if (!GetLoadFromSaveGame()) {
        // Run at 0.2s so k_punk_41aa_en.ncs has finished spawning the beach party showdown.
        DelayCommand(0.2, HandleUnk41aaVima());
    }
}

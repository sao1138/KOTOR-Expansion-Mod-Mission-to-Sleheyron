#include "cp_inc_tat"

void main() {
	object oHunter = GetWaypointByTag("tat18_hunter_01");
	object oKrayt = GetWaypointByTag("tat18_kraytdrag");
	object oKomad = GetWaypointByTag("tat18_11komad_01");

	if (GetGlobalNumber("tat17_starmap") >= 80 && GetIsObjectValid(oKrayt) == TRUE) {
		DestroyObject(oKrayt);
		DestroyObject(oHunter);
		DestroyObject(oKomad);
	}

	CP_SandRepFix();
}

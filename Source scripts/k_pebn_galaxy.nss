// Prototypes
void sub3(string stringParam1);
int sub2();
void sub1(string stringParam1, int intParam2, int intParam3, float floatParam4);

void sub3(string stringParam1) {
	if ((!ShipBuild())) {
		PrintString(stringParam1);
	}
}

int sub2() {
	int nGlobal = GetGlobalNumber("K_CURRENT_PLANET");
	if ((nGlobal == 5)) {
		return 0;
	}
	else {
		if ((nGlobal == 10)) {
			return 1;
		}
		else {
			if ((nGlobal == 15)) {
				return 3;
			}
			else {
				if ((nGlobal == 20)) {
					return 5;
				}
				else {
					if ((nGlobal == 25)) {
						return 6;
					}
					else {
						if ((nGlobal == 30)) {
							return 7;
						}
						else {
							if ((nGlobal == 35)) {
								return 4;
							}
							else {
								if ((nGlobal == 40)) {
									return 8;
								}
								else {
									if ((nGlobal == 45)) {
										return 9;
									}
									else {
										if ((nGlobal == 50)) {
											return 10;
										}
									}
								}
							}
						}
					}
				}
			}
		}
	}
	return (-1);
}

void sub1(string stringParam1, int intParam2, int intParam3, float floatParam4) {
	if ((!ShipBuild())) {
		AurPostString(stringParam1, intParam2, intParam3, floatParam4);
	}
}

void main() {
	sub1("Running v3.0", 5, 5, 3.0);
	int int1 = sub2();
	if ((int1 == (-1))) {
		(int1 == 3);
	}
	int nGlobal = GetGlobalNumber("K_KOTOR_MASTER");
	if ((nGlobal == 10)) {
		SetPlanetAvailable(3, 1);
		SetPlanetSelectable(3, 1);
	}
	if ((nGlobal == 15)) {
		SetPlanetAvailable(3, 1);
		SetPlanetSelectable(3, 1);
		SetPlanetAvailable(5, 1);
		SetPlanetSelectable(5, 1);
		SetPlanetAvailable(6, 1);
		SetPlanetSelectable(6, 1);
		SetPlanetAvailable(7, 1);
		SetPlanetSelectable(7, 1);
		SetPlanetAvailable(4, 1);
		SetPlanetSelectable(4, 1);
		SetPlanetAvailable(12, 1);
		SetPlanetSelectable(12, 1);
      //  SetPlanetAvailable(13, 1);
	//	SetPlanetSelectable(13, 1);
        
		if (GetIsLiveContentAvailable(1)) {
			SetPlanetAvailable(11, 1);
			SetPlanetSelectable(11, 1);
		}
		else {
			if (GetIsLiveContentAvailable(2)) {
				SetPlanetAvailable(12, 1);
				SetPlanetSelectable(12, 1);
			}
			else {
				if (GetIsLiveContentAvailable(3)) {
					SetPlanetAvailable(13, 1);
					SetPlanetSelectable(13, 1);
				}
				else {
					if (GetIsLiveContentAvailable(4)) {
						SetPlanetAvailable(14, 1);
						SetPlanetSelectable(14, 1);
					}
					else {
						if (GetIsLiveContentAvailable(5)) {
							SetPlanetAvailable(15, 1);
							SetPlanetSelectable(15, 1);
						}
						else {
							if (GetIsLiveContentAvailable(6)) {
								SetPlanetAvailable(16, 1);
								SetPlanetSelectable(16, 1);
							}
						}
					}
				}
			}
		}
		sub1("journal removed", 5, 5, 1.0);
		RemoveJournalQuestEntry("k_ebonhawk");
	}
	if ((nGlobal == 20)) {
		SetPlanetAvailable(3, 1);
		SetPlanetSelectable(3, 0);
		SetPlanetAvailable(5, 1);
		SetPlanetSelectable(5, 1);
		SetPlanetAvailable(6, 1);
		SetPlanetSelectable(6, 1);
		SetPlanetAvailable(7, 1);
		SetPlanetSelectable(7, 1);
		SetPlanetAvailable(4, 1);
		SetPlanetSelectable(4, 1);
		SetPlanetAvailable(12, 1);
		SetPlanetSelectable(12, 1);
	}
	if ((nGlobal == 30)) {
		SetPlanetAvailable(9, 1);
		SetPlanetSelectable(9, 1);
	}
	if ((nGlobal == 50)) {
		if (GetIsLiveContentAvailable(1)) {
			sub3("GALAXY MAP DEBUG ********************** Live Planet 1 is now unselectable");
			SetPlanetSelectable(11, 0);
		}
		if (GetIsLiveContentAvailable(2)) {
			SetPlanetSelectable(12, 0);
		}
		if (GetIsLiveContentAvailable(3)) {
			SetPlanetSelectable(13, 0);
		}
		if (GetIsLiveContentAvailable(4)) {
			SetPlanetSelectable(14, 0);
		}
		if (GetIsLiveContentAvailable(5)) {
			SetPlanetSelectable(15, 0);
		}
		if (GetIsLiveContentAvailable(6)) {
			SetPlanetSelectable(16, 0);
		}
		SetPlanetSelectable(9, 0);
		SetPlanetAvailable(10, 1);
		SetPlanetSelectable(10, 1);
	}
	if ((nGlobal == 60)) {
		SetPlanetSelectable(10, 0);
		return;
	}
	ShowGalaxyMap(int1);
}


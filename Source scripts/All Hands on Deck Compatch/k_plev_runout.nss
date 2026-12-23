//////////////////////////////////////////////////////////////////////////////////
/*
	Fired by lev40_bast400.dlg in lev_m40aa (Leviathan Prison Block).
	
	This script originally just ran Bastila, Carth, and the player out of their
	force cages to waypoints near the room entrance (although the player starts
	already at the destination waypoint in the vanilla game). It now also runs
	the added jailed party members out of their cell, and switches the camera
	to show them.
	
	DP 2022-05-16																*/
//////////////////////////////////////////////////////////////////////////////////

#include "dp_inc_lev_ahod"

void main() {
	
	object oPC = GetFirstPC();
	object oBast = GetObjectByTag("bastila", 0);
	object oCarth = GetObjectByTag("carth", 0);
	location lPC1st = Location(Vector(22.46,44.01,9.00), 54.38);
	
	SetGlobalFadeIn(0.0, 0.5);
	
	NoClicksFor(6.0);
	
	AssignCommand(oBast, ActionForceMoveToObject(GetObjectByTag("lev40_wpbastilarun", 0), TRUE, 1.0, 10.0));
	
	DelayCommand(0.5, AssignCommand(oCarth, ActionForceMoveToObject(GetObjectByTag("lev40_wpcarthrun", 0), TRUE, 1.0, 10.0)));
	
	DelayCommand(0.5, AssignCommand(oPC, ActionForceMoveToObject(GetObjectByTag("lev40_wppcrun", 0), TRUE, 1.0, 10.0)));
	
	DelayCommand(2.5, DP_RunJailedParty(0.85));
	DelayCommand(3.0, SetDialogPlaceableCamera(100));
}

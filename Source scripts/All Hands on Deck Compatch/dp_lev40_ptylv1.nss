//////////////////////////////////////////////////////////////////////////////////
/*
	Fired by lev40_bast400.dlg in lev_m40aa (Leviathan Prison Block).
	
	This script fires on the first of two added nodes, running the party to
	the equipment room after Bastila tells them to grab their gear and leave.
	
	DP 2022-05-16																*/
//////////////////////////////////////////////////////////////////////////////////

#include "dp_inc_lev_ahod"

void main() {
	
	object oWP01 = GetObjectByTag("lev40_wpequipdoor", 0);
	object oDoor1 = GetNearestObjectByTag("lev_stddoor", OBJECT_SELF, 1);
	object oDoor2 = GetNearestObjectByTag("lev_impdoor", OBJECT_SELF, 1);
	location lDest = Location(Vector(20.04,75.61,9.00), 0.00);
	
	ActionPauseConversation();
	
	NoClicksFor(6.0);
	
	SetGlobalFadeOut(4.0, 1.0);
	
	DelayCommand(0.7, AssignCommand(oDoor1, ActionOpenDoor(oDoor1)));
	DelayCommand(5.2, AssignCommand(oDoor2, ActionOpenDoor(oDoor2)));
	
	// Run the party to the equipment room.
	DP_RunLevPartyDown(lDest, 0.7);
	
	// Destroy the stunt escaped party members under the fadeout.
	DelayCommand(5.1, DP_DestroyLevParty());
	
	DelayCommand(6.0, ActionResumeConversation());
}

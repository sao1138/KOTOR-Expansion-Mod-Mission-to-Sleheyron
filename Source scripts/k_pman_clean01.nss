
#include "k_inc_man"


void main() {
	DestroyObject(GetItemPossessedBy(GetPCSpeaker(), "W_REPKEY"), 0.0, 0, 0.0);
	DestroyObject(GetItemPossessedBy(GetPCSpeaker(), "W_REPKEY2"), 0.0, 0, 0.0);
	DestroyObject(GetItemPossessedBy(GetPCSpeaker(), "man28_toxic"), 0.0, 0, 0.0);
	DestroyObject(GetItemPossessedBy(GetPCSpeaker(), "man28_environment"), 0.0, 0, 0.0);
	DestroyObject(GetItemPossessedBy(GetPCSpeaker(), "man28_sonic"), 0.0, 0, 0.0);
    
      location lSpawn1 = Location(Vector(44.40722, 61.79573, 57.50344), -90.0);
    location pSpawn = Location(Vector(51.3, 62.1, 57.50344), 90.0);
            UT_CreateObject(OBJECT_TYPE_CREATURE, "man26_cutsel01", lSpawn1);
    
                  object oPC = GetFirstPC();
    
    
	
	object oDoor = GetObjectByTag("man26ac_door30", 0);
					
					AssignCommand(oDoor, ActionOpenDoor(oDoor));
					
					oDoor = GetObjectByTag("man26ac_door31", 0);
					
					AssignCommand(oDoor, ActionOpenDoor(oDoor));
 //   ActionPauseConversation();
    
  //  SetGlobalFadeOut(1.0, 0.5);
    
    
 DelayCommand(5.0,   AssignCommand(oPC, ActionJumpToLocation(pSpawn)));
    
   //     SetGlobalFadeOut(6.0, 0.5);
  //  ActionResumeConversation();
    
    
    	DelayCommand(7.0, AssignCommand(GetObjectByTag("man26_cutsel01", 0), ActionStartConversation(GetFirstPC(), "man26_selambush", 0, 0, 0, "", "", "", "", "", "")));
    
    

    
}

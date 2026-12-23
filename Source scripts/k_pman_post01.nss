// GetStringByStrRef hotfix



#include "k_inc_man"

void main() {
    
     object oPC = GetFirstPC();
    object oSlem = GetObjectByTag("man26_cutsel01");
    
 //       location lSpawn1 = Location(Vector(44.40722, 61.79573, 57.50344), -90.0);
  //          UT_CreateObject(OBJECT_TYPE_CREATURE, "man26_selamb2", lSpawn1);
    
    
    
 	
	if (GetManaanStarMapFound() && HasNeverTriggered())
		{
        AssignCommand(oPC, ActionStartConversation(oSlem, "man26_selambush", FALSE, FALSE));
        		}
}

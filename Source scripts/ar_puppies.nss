#include "k_inc_utility"


void main(){

    // Get the NPC object
    object oNPC = OBJECT_SELF; 
    object oPlayer = GetPCSpeaker();

    location RakSpawn = GetLocation(oNPC);
    
    

    UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_helppup1", RakSpawn);
            UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_helppup2", RakSpawn);
        
    }
    
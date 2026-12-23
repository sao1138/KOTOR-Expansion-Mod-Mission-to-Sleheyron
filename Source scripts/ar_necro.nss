#include "k_inc_utility"


void main(){

    // Get the NPC object
    object oNPC = OBJECT_SELF; 
    object oPlayer = GetPCSpeaker();
object oNecro = GetObjectByTag("ar_alchem");
    location RakSpawn = GetLocation(oNPC);
    
    
    if (!GetIsDead(oNecro))
    {
     DestroyObject(oNPC);
    UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_rakghoul", RakSpawn);
    }
    }
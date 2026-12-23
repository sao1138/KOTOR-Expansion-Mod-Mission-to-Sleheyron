#include "k_inc_utility"


void main(){

    // Get the NPC object
    object oNPC = OBJECT_SELF; 
    object oPlayer = GetPCSpeaker();
object oNecro = GetObjectByTag("ar_alchem");
    location RakSpawn = GetLocation(oNPC);
    
    
    int nCount = 0;
    object oExisting = GetFirstObjectInArea(GetArea(oNPC));
    while (GetIsObjectValid(oExisting)) {
        if (GetTag(oExisting) == "ar_assembled") {
            nCount++;
        }
        oExisting = GetNextObjectInArea(GetArea(oNPC));
    }
  //  if (buildnumber == 1)
   // {
    
    if (nCount < 6) {
        UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_assembled", RakSpawn);   // }
    }
}
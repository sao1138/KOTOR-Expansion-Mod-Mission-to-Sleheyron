#include "k_inc_utility"


void main() {
    
    object oPC = GetFirstPC();
    object t3 = GetObjectByTag("x_T3M4");
    
    location lSpawn1 = Location(Vector(43.0, 44.0, 1.8), 180.0);
     
    
        UT_CreateObject(OBJECT_TYPE_CREATURE, t3, lSpawn1);


}
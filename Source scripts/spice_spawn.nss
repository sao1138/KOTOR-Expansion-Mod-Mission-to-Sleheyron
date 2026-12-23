#include "k_inc_utility"


void main() {
    
    object oPC = GetFirstPC();
    
    location lSpawn1 = Location(Vector(-0.10633, -0.62344, 0.000001), 270.0);
     location lSpawn2 = Location(Vector(1.314512, -0.01451, 0.000001), 270.0);
     location lSpawn3 = Location(Vector(-1.73015, -0.21749, 0.000001), 270.0);
    
        UT_CreateObject(OBJECT_TYPE_CREATURE, "slemsithcomm01", lSpawn1);
        UT_CreateObject(OBJECT_TYPE_CREATURE, "slemsithtroop01", lSpawn2);
    UT_CreateObject(OBJECT_TYPE_CREATURE, "slemsithtroop02", lSpawn3);
    

}
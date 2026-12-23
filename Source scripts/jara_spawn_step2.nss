#include "k_inc_utility"

void main() {
    
    location lSpawn = Location(Vector(157.41, 78.29, 12.46), 0.0);
    
    if (GetGlobalBoolean("DAN_STARMAP_DONE"))
    {
        UT_CreateObject(OBJECT_TYPE_CREATURE, "g_jara", lSpawn);
        ;
    }
}
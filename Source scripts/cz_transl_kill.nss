#include "k_inc_utility"

void main() {
    
    //location lSpawn = Location(Vector(-123.79, 61.57, 1.57), 0.0);
    
   	object oGoodbye;	
    oGoodbye = GetObjectByTag("cz_broken");
       // UT_CreateObject(OBJECT_TYPE_CREATURE, "cz_transl", lSpawn);
        DelayCommand(1.0, DestroyObject(oGoodbye));
    
}
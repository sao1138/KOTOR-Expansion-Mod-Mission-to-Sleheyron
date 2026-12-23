#include "k_inc_utility"

void main()
{
    string sNPCTagToCheck = "slem_trandoshan"; // Replace with the actual RESREF. Not the tag!
    object oExistingNPC = GetObjectByTag(sNPCTagToCheck);
    location lSpawn = Location(Vector(-146.6, 59.02, 0.0), 88.8);
    
   if (!GetIsObjectValid(oExistingNPC))
    {
        object oPC = GetFirstPC();
       
        UT_CreateObject(OBJECT_TYPE_CREATURE, "slem_trandoshan", lSpawn); //note the resref is repeated as a string.
    }
}
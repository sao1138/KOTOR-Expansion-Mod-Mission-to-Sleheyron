#include "k_inc_utility"

void main()
{
    string sNPCTagToCheck = "p_vimasunrider"; // Replace with the actual RESREF. Not the tag!
   object oExistingNPC = GetObjectByTag(sNPCTagToCheck);
   // location lSpawn = Location(Vector(135.28, 137.08, 10.36), 0.0);
    
   if (GetIsObjectValid(oExistingNPC))
    {
        object oPC = GetFirstPC();
        string sMessage = "Server Message: NPC with tag '" + sNPCTagToCheck + "' does exist.";
        SendMessageToPC(oPC, sMessage);
     //   UT_CreateObject(OBJECT_TYPE_CREATURE, "g_gizka016", lSpawn); //note the resref is repeated as a string.
    }
     if (GetDistanceBetween(GetPCSpeaker(), GetObjectByTag("p_vima_sunrider")) <= 10.0)
    {
        string sMessage = "Server Message: NPC with tag '" + sNPCTagToCheck + "' is nearby.";
        }
}
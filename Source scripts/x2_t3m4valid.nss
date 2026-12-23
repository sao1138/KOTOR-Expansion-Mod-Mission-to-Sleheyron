#include "k_inc_debug"



 

int StartingConditional()

{

    object oPC = GetPCSpeaker();

    object oTarget = GetObjectByTag("x2_t3m4");

 

    if (oTarget != OBJECT_INVALID)

    {

      //  SendMessageToPC(oPC, "Vima Sunrider is present in the module.");

        return TRUE;

    }

    else

    {

       // SendMessageToPC(oPC, "Vima Sunrider is not present in the module.");

        return FALSE;

    }

}

 
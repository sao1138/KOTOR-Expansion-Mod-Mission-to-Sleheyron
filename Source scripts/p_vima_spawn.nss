//:: p_vima_spawn (based on k_hen_spawn01)
/*
    v1.0
    Henchmen On Spawn In (without DR_SpawnCreatureTreasure)
*/
#include "k_inc_generic"
#include "k_inc_debug"

void main()
{
    //added march 10,03 by Aidan
    SetIsDestroyable(TRUE,TRUE,TRUE);

    // GN_SetListeningPatterns() without DR_SpawnCreatureTreasure(OBJECT_SELF)
    SetListening(OBJECT_SELF, TRUE);
    SetListenPattern(OBJECT_SELF, "GEN_I_WAS_ATTACKED", 1);
    SetListenPattern(OBJECT_SELF, "GEN_I_AM_DEAD", 3);
    SetListenPattern(OBJECT_SELF, "GEN_CALL_TO_ARMS", 6);
    if(GetHasSpell(FORCE_POWER_SUPRESS_FORCE) || GetHasSpell(FORCE_POWER_FORCE_BREACH))
    {
        SetListenPattern(OBJECT_SELF, "GEN_SUPRESS_FORCE", 9);
    }
    SetListenPattern(OBJECT_SELF, "GEN_GRENADE_TOSSED", 12);
    SetListenPattern(OBJECT_SELF, "GEN_I_SEE_AN_ENEMY", 14);
    SetListenPattern(OBJECT_SELF, "GEN_COMBAT_ACTIVE", 15);

    GN_SetUpWayPoints();

    if(GN_GetSpawnInCondition(SW_FLAG_DYNAMIC_COMBAT_ZONE) || GetIsEncounterCreature())
    {
        string sController;
        int nCount = 1;
        object oController, oTest;
        float fNear;
        float fClosest = 100.0;

        for(nCount; nCount < 40; nCount++)
        {
            if(nCount < 10)
            {
                sController = "ZoneController" + "0" + IntToString(nCount);
            }
            else
            {
                sController = "ZoneController" + IntToString(nCount);
            }
            oTest = GetObjectByTag(sController);
            if(GetIsObjectValid(oTest))
            {
                fNear = GetDistanceBetween(OBJECT_SELF, oTest);
                if(fNear < fClosest)
                {
                    fClosest = fNear;
                    oController = oTest;
                }
            }
        }
        if(GetIsObjectValid(oController) && fClosest < 30.0)
        {
            int nZone = StringToInt(GetStringRight(GetTag(oController), 2));
            SetLocalNumber(OBJECT_SELF, SW_NUMBER_COMBAT_ZONE, nZone);
        }
    }
}

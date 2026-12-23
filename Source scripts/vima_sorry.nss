//:: k_swg_bastila11
/*
    The Vima romance dialogue is starting
    and the third starmap has been found
*/
//:: Created By: David Gaider (and modified by SAO1138!)
//:: Copyright (c) 2002 Bioware Corp.

#include "k_inc_debug"

int StartingConditional()
{
     int nJournalEntry = GetJournalEntry("vima");

    int nLevel = GetHitDice(GetFirstPC());
 
    int nPlot = GetGlobalNumber("K_STAR_MAP");
    if ((nPlot > 19))
    {
        return TRUE;
    }

    return FALSE;
}


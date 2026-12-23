#include "k_inc_debug"

int StartingConditional()
{
    int nStage1 = GetJournalEntry("cz_slequest");
    int nStage2 = GetJournalEntry("hh_slequest");
    int nStage3 = GetJournalEntry("ar_slequest");

    if ( (nStage1 == 5) && (nStage2 == 9) && (nStage3 == 8) )
    {
        return TRUE;
    }
    else
    {
        return FALSE;
    }
}
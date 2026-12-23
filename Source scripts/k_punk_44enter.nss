#include "k_inc_debug"

void main() {
     object oTarget = GetFirstPC(); // Or define the target object appropriately
	
	Db_PostString("Firing Area Stript = " + IntToString(GetGlobalBoolean("punk_stargem")), 5, 5, 5.0);
	
	if (GetGlobalBoolean("punk_stargem") == TRUE)
		{
			SetLocked(GetObjectByTag("unk44_stardoor", 0), FALSE);
		}
	
	if (GetGlobalNumber("G_FinalChoice") > 0)
		{
			SetLocked(GetObjectByTag("unk44_exitdoor", 0), FALSE);
		}
    if (GetJournalEntry("slequest") >= 70) //Vima's Battle Meditation
 
    {

    // Apply +2 AC
    ApplyEffectToObject(DURATION_TYPE_TEMPORARY, EffectACIncrease(2), oTarget, 1000.0f); // Duration in seconds

    // Apply +2 Attack Bonus (This might need to be implemented differently depending on the game)
    ApplyEffectToObject(DURATION_TYPE_TEMPORARY, EffectAttackIncrease(2), oTarget, 1000.0f); // Duration in seconds
    
    }
}

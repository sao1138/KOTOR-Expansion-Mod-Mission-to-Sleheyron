#include "k_inc_utility"

void main()
{
    object oPC = GetFirstPC();
    object oSlem = GetObjectByTag("slemtwilekm");
    object oVima_slave = GetObjectByTag("p_vima_sunrider"); //Enslaved Vima	
    object oVima_party = GetObjectByTag("p_vimasunrider"); //Companion Vima
     int nJournalEntry = GetJournalEntry("slequest");
    int nJournalEntry2 = GetJournalEntry("vima");
    int nJournalEntry3 = GetJournalEntry("wk_slequest");
    	object oAreaObject;
    
  

    if (GetIsObjectValid(oPC) && GetIsObjectValid(oSlem)  )
    {
        AssignCommand(oPC, ActionStartConversation(oSlem, "enter_cantina", FALSE, FALSE));
    }
    
   
    if (nJournalEntry >= 40)  DestroyObject(oVima_slave);
    if (nJournalEntry >= 40)  DestroyObject(GetObjectByTag("bowman"));
    if (nJournalEntry >= 40)  DestroyObject(GetObjectByTag("iriaxe01")); 
    if (nJournalEntry >= 40)  DestroyObject(GetObjectByTag("skeev_snuk"));
 if (nJournalEntry3 >= 3)  DestroyObject(GetObjectByTag("slem_wook"));
 if (nJournalEntry3 >= 3)  DestroyObject(GetObjectByTag("slem_trandoshan"));

    if ( (nJournalEntry >= 70) && (nJournalEntry2 <= 4) && (!GetLoadFromSaveGame() ) ) DelayCommand(0.5, AssignCommand(oPC, ActionStartConversation(oVima_party, "galaxy_end", FALSE, FALSE)) );
 
    
    
  
        
        
}
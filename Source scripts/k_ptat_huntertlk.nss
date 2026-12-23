// Byte code does not match

void main() {
 	object oEntering = GetEnteringObject();
 	object oTat18_hunter_01 = GetObjectByTag("tat18_hunter_01", 0);
    
    	object oHunter = GetWaypointByTag("tat18_hunter_01");
    		object oKrayt = GetWaypointByTag("tat18_kraytdrag");
    object oKomad = GetWaypointByTag("tat18_11komad_01");
    
             int nJournalEntry = GetJournalEntry("tat17_starmap");
    
    
 	if (((GetIsPC(oEntering) == 1) && (GetIsObjectValid(oTat18_hunter_01) == 1))) {
        
        
        if (GetGlobalNumber("tat17_starmap") >= 80 && GetIsObjectValid(oKrayt) == TRUE)
    	{
        DestroyObject(oKrayt);
        DestroyObject(oHunter);
        }
        
        
 		AssignCommand(oTat18_hunter_01, ActionStartConversation(oEntering, "", 0, 0, 1, "", "", "", "", "", ""));
 	}
 }



void main()
{
    
    object oHunter = GetWaypointByTag("tat18_hunter_01");
    		object oKrayt = GetWaypointByTag("tat18_kraytdrag");
    object oKomad = GetWaypointByTag("tat18_11komad_01");
             int nJournalEntry = GetJournalEntry("tat17_starmap");
    
    
    
    
    if (nJournalEntry >= 80)
    	{
        DestroyObject(oKrayt);
        DestroyObject(oHunter);
                        DestroyObject(oKomad);
        
        }
    
}

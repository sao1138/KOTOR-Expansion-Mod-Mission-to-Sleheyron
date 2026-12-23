int StartingConditional()
{
        string sNPCTagToCheck1 = "terenf"; 
         object oExistingNPC1 = GetObjectByTag(sNPCTagToCheck1);
    
    int nJournalEntry = GetJournalEntry("slequest");
 
    
    
      if  ( (nJournalEntry == 60) && (GetIsObjectValid(oExistingNPC1)))      return TRUE;
    
    
    
    return FALSE;
}
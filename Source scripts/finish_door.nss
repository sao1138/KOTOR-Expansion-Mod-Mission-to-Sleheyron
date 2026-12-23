int StartingConditional()
{
    object oDoor = GetObjectByTag("slef02_dor04");
    int nJournalEntry = GetJournalEntry("slequest");
    if (nJournalEntry == 65)  AssignCommand(oDoor,ActionOpenDoor(oDoor) );
    
    
     
    
    
    
    
   
}
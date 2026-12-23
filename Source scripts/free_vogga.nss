void main()
{
    int nJournalEntry = GetJournalEntry("hh_slequest");
    object oGoodbye = GetObjectByTag("slem42jail");
    
    
    
        if (nJournalEntry == 8) DestroyObject(oGoodbye);
    
}
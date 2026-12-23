void main()
{
    object oPC = GetFirstPC();
    string sItemResRef = "fresh_egg"; // Replace with the ResRef of the item

    CreateItemOnObject(sItemResRef, oPC, 1); // Give 3 of the item
    object oGoodbye;
oGoodbye = GetObjectByTag("sith_egg");
AddJournalQuestEntry("tt_slequest", 3, 0);
DelayCommand(1.0, DestroyObject(oGoodbye));
    
}
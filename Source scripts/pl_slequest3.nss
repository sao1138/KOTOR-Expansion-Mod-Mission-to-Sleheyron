int StartingConditional()

{

int nJournalEntry = GetJournalEntry("pl_slequest");

if (nJournalEntry == 3) return TRUE;

return FALSE;

}
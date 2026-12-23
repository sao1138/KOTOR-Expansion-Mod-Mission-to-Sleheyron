int StartingConditional()

{

int nJournalEntry = GetJournalEntry("pl_slequest");

if (nJournalEntry == 5) return TRUE;

return FALSE;

}
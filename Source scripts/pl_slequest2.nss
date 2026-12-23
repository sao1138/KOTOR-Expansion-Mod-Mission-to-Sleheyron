int StartingConditional()

{

int nJournalEntry = GetJournalEntry("pl_slequest");

if (nJournalEntry == 2) return TRUE;

return FALSE;

}
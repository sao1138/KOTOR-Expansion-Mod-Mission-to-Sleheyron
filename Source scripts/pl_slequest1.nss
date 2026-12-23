int StartingConditional()

{

int nJournalEntry = GetJournalEntry("pl_slequest");

if (nJournalEntry == 1) return TRUE;

return FALSE;

}
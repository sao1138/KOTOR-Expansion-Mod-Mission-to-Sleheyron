int StartingConditional()

{

int nJournalEntry = GetJournalEntry("pl_slequest");

if (nJournalEntry == 4) return TRUE;

return FALSE;

}
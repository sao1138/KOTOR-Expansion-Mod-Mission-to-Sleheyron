int StartingConditional()

{

int nJournalEntry = GetJournalEntry("qs_slequest");

if (nJournalEntry == 1) return TRUE;

return FALSE;

}
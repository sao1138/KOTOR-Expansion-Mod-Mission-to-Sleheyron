int StartingConditional()

{

int nJournalEntry = GetJournalEntry("qs_slequest");

if (nJournalEntry == 2) return TRUE;

return FALSE;

}
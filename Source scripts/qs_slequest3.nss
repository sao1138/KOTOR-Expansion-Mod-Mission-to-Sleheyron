int StartingConditional()

{

int nJournalEntry = GetJournalEntry("qs_slequest");

if (nJournalEntry == 3) return TRUE;

return FALSE;

}
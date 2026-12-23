int StartingConditional()

{

int nJournalEntry = GetJournalEntry("qs_slequest");

if (nJournalEntry == 4) return TRUE;

return FALSE;

}
void CheckDataInterface(object oPC);

void CheckDataInterface(object oPC)
{
    int nStage = GetJournalEntry("Enforcer");
    if (nStage > 0 && nStage < 40 && GetIsObjectValid(GetItemPossessedBy(oPC, "dinterface05")))
    {
        AddJournalQuestEntry("Enforcer", 40, FALSE);
    }
}

void main()
{
    object oPC = GetFirstPC();
    int nStage = GetJournalEntry("Enforcer");
    if (nStage <= 0 || nStage >= 40)
    {
        return;
    }
    if (GetIsObjectValid(GetItemPossessedBy(oPC, "dinterface05")))
    {
        AddJournalQuestEntry("Enforcer", 40, FALSE);
        return;
    }
    AssignCommand(oPC, DelayCommand(0.1, CheckDataInterface(oPC)));
}

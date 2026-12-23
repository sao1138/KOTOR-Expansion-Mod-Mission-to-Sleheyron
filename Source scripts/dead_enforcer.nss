void CheckEnforcerDatapad(object oPC);

void CheckEnforcerDatapad(object oPC)
{
    int nStage = GetJournalEntry("Enforcer");
    if (nStage != 5)
    {
        return;
    }
    if (GetIsObjectValid(GetItemPossessedBy(oPC, "enfordp")))
    {
        AddJournalQuestEntry("Enforcer", 15, FALSE);
        return;
    }
    DelayCommand(0.5, CheckEnforcerDatapad(oPC));
}

void main()
{
    object oPC = GetFirstPC();
    int nCurrentStage = GetJournalEntry("Enforcer");
    if (nCurrentStage == 5 && GetIsObjectValid(GetItemPossessedBy(oPC, "enfordp")))
    {
        AddJournalQuestEntry("Enforcer", 15, FALSE);
        return;
    }
    if (nCurrentStage < 15 && OBJECT_SELF == GetObjectByTag("arenaenforcer3"))
    {
        AddJournalQuestEntry("Enforcer", 5, TRUE);
        AssignCommand(oPC, DelayCommand(0.5, CheckEnforcerDatapad(oPC)));
    }
}

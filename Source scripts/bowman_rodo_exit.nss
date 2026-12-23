void DoBowmanWalk()
{
    // Walk toward Rodo's shop exit door (slem19_dor00 at 0.04, -10.42, 0.08)
    location lDoor = Location(Vector(0.04, -9.8, 0.05), 270.0);
    ClearAllActions();
    ActionMoveToLocation(lDoor, FALSE);
}

void StartBowmanExit(object oNPC)
{
    if (!GetIsObjectValid(oNPC)) return;

    if (GetIsConversationActive())
    {
        DelayCommand(0.2, StartBowmanExit(oNPC));
        return;
    }

    AssignCommand(oNPC, DoBowmanWalk());
    DelayCommand(1.5, DestroyObject(oNPC));
}

void main()
{
    object oNPC = GetObjectByTag("bowman_rodo");
    if (!GetIsObjectValid(oNPC)) return;

    AssignCommand(GetFirstPC(), DelayCommand(0.1, StartBowmanExit(oNPC)));
}



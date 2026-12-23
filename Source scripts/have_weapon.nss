void OpenPartyPicker()
{
    if (GetIsConversationActive())
    {
        DelayCommand(0.5, OpenPartyPicker());
        return;
    }

    if (GetPartyMemberCount() == 1)
    {
        ShowPartySelectionGUI();
    }
}

void main()
{
    object oPC = GetFirstPC(); // Get the player character speaking

    object oWeapon = GetItemInSlot(INVENTORY_SLOT_RIGHTWEAPON, oPC);
    object oFS = GetObjectByTag("bloodfist4");
    int nJournalEntry = GetJournalEntry("slequest");

    if ((GetIsObjectValid(oWeapon)) && (nJournalEntry < 55))
    {
        DelayCommand(0.2, ChangeToStandardFaction(oFS, STANDARD_FACTION_NEUTRAL));
        AssignCommand(oPC, ActionStartConversation(oFS, "bloodaxebark", FALSE, FALSE));
        if (GetPartyMemberCount() == 1)
        {
            AssignCommand(oPC, DelayCommand(0.5, OpenPartyPicker()));
        }
    }
}


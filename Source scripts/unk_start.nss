//void main()
//{
    // Get the NPC object
 //   object oNPC = GetObjectByTag("slemsithcomm02");

    // Get the player object
 //   object oPC = GetFirstPC();

    // Start the conversation
 //   int nJournalEntry = GetJournalEntry("ar_slequest");
 //   if (nJournalEntry <= 1) AssignCommand(oPC, ActionStartConversation(oNPC));
//}

void main() {
      object oVima = GetObjectByTag("p_vimasunrider");
    object oCarth = GetObjectByTag("Carth");
          int nJournalEntry1 = GetJournalEntry("k_starforge");
    object oPC = GetFirstPC();
    
      int nJournalEntry2 = GetJournalEntry("slequest");
     if (nJournalEntry1 == 50)  DelayCommand(2.0, AssignCommand(GetObjectByTag("carth", 0), ActionStartConversation(oPC, "unk41_carth", FALSE, CONVERSATION_TYPE_CINEMATIC, TRUE)));
    
  //  {
    //      AssignCommand(oPC, ActionStartConversation(oCarth, "unk41_carth"));
 //   }
    }
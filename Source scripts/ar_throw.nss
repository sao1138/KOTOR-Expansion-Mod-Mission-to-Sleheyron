

void main()
{ object oNPC = OBJECT_SELF; 
    object oPlayer = GetPCSpeaker();
    
    int choice = Random(3);
    
    
    
    if (choice == 0) AssignCommand(oNPC, ActionCastSpellAtObject(87, oPlayer));
    
    else     if (choice == 1)    AssignCommand(oNPC, ActionCastSpellAtObject(88, oPlayer));
    
    else     if (choice == 2)        AssignCommand(oNPC, ActionCastSpellAtObject(91, oPlayer));
    
    
}

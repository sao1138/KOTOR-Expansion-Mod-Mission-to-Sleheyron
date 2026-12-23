void main()
{
    object oPC = GetPCSpeaker(); // Get the player character speaking (if applicable)
                                 // Adjust GetPC... function if triggered differently

    object oMainHand = GetItemInSlot(INVENTORY_SLOT_RIGHTWEAPON, oPC);
    object oOffHand = GetItemInSlot(INVENTORY_SLOT_LEFTWEAPON, oPC);
    object oBloodaxe = GetObjectByTag("bloodaxe_duel1");
     object oBowman = GetObjectByTag("bowman_duel1");
    
    SetGlobalFadeOut(1.0, 2.0);


    if (GetIsObjectValid(oMainHand))
    {
        AssignCommand(oPC, ActionUnequipItem(oMainHand));
        
    
    }

    if (GetIsObjectValid(oOffHand))
    {
        AssignCommand(oPC, ActionUnequipItem(oOffHand));
    }
    
    
       if (GetIsObjectValid(oBloodaxe))
        {
            DestroyObject(oBloodaxe, 0.0); // 0.0 for immediate destruction
        }

       
        if (GetIsObjectValid(oBowman))
        {
            DestroyObject(oBowman, 0.0); // 0.0 for immediate destruction
        }
    
    DelayCommand(0.1,SetGlobalFadeIn(2.0,1.0));
    
}
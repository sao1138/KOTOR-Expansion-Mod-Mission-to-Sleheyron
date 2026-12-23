#include "k_inc_utility"


void main()
{
          object oPC = GetFirstPC();
                   object oFS = GetObjectByTag("rhendy_f");
    
    
    
     object oDoor = GetObjectByTag("sle99_door02");
   object oDoor2 = GetObjectByTag("sle99_door01"); 
     object oDoor3 = GetObjectByTag("bogga_door");
    
    object civ1 = GetObjectByTag("civ1"); 
     object civ2 = GetObjectByTag("civ2"); 
     object civ3 = GetObjectByTag("civ3"); 
     object civ4 = GetObjectByTag("civ4"); 
     object civ5 = GetObjectByTag("civ5"); 
     object civ6 = GetObjectByTag("civ6"); 
    
     int nJournalEntry = GetJournalEntry("slequest");
    location lSpawn = Location(Vector(-16.1377, -19.26, 5.0414), 81.77);
        location lSpawn1 = Location(Vector(-4.57, -87.74, 2.4355), 81.77);
        location lSpawn2 = Location(Vector(-30.75, -99.66, 2.435), 81.77);
        location lSpawn3 = Location(Vector(-96.1673, -121.204, 2.435), 81.77);
        location lSpawn4 = Location(Vector(-108.590, -136.432, 2.4355), 81.77);
        location lSpawn5 = Location(Vector(-144.557, -138.536, 2.4355), 81.77);
        location lSpawn6 = Location(Vector(-141.751, -103.672, 2.4355), 81.77);
        location lSpawn7 = Location(Vector(-175.113, -84.4364, 2.435530), 81.77);
    
    
    if ((nJournalEntry == 60) && (!GetLoadFromSaveGame() && (!GetIsObjectValid(oFS) ) ) )
    {
        // Condition met, schedule the faction change
      DelayCommand(1.0, ChangeFactionByFaction(STANDARD_FACTION_NEUTRAL, STANDARD_FACTION_HOSTILE_1));
     //   return TRUE; // Return TRUE so any associated dialogue/event continues
    SetLocked(oDoor,TRUE);
    AssignCommand(oDoor,ActionCloseDoor(oDoor));
        
        SetLocked(oDoor2,TRUE);
    AssignCommand(oDoor2,ActionCloseDoor(oDoor2));
        
               SetLocked(oDoor3,TRUE);
    AssignCommand(oDoor3,ActionCloseDoor(oDoor3));
        
         
        UT_CreateObject(OBJECT_TYPE_CREATURE, "rhendy_f", lSpawn);
                UT_CreateObject(OBJECT_TYPE_CREATURE, "gg1", lSpawn);
        
                UT_CreateObject(OBJECT_TYPE_CREATURE, "gg2", lSpawn);
        
        

        UT_CreateObject(OBJECT_TYPE_CREATURE, "iri_enforcer1", lSpawn1);
        UT_CreateObject(OBJECT_TYPE_CREATURE, "iri_enforcer2", lSpawn2);
        UT_CreateObject(OBJECT_TYPE_CREATURE, "iri_enforcer3", lSpawn3);
        UT_CreateObject(OBJECT_TYPE_CREATURE, "iri_enforcer4", lSpawn4);
        UT_CreateObject(OBJECT_TYPE_CREATURE, "iri_enforcer5", lSpawn5);
        UT_CreateObject(OBJECT_TYPE_CREATURE, "iri_enforcer6", lSpawn6);
        UT_CreateObject(OBJECT_TYPE_CREATURE, "iri_enforcer7", lSpawn6);
        DestroyObject(GetObjectByTag("bowman_duel1"));
        DestroyObject(GetObjectByTag("bloodaxe_duel1"));
     //   AssignCommand(oPC, ActionStartConversation(oFS, "finale_speech", FALSE, FALSE));
        
        }
      if (nJournalEntry >= 70)
    {
        DestroyObject(GetObjectByTag("rhendy_f"));
        DestroyObject(GetObjectByTag("spectre3f"));
        DestroyObject(GetObjectByTag("spectre2f"));
        DestroyObject(GetObjectByTag("spectre1f"));
        DestroyObject(GetObjectByTag("security_chieff"));
        DestroyObject(GetObjectByTag("slemsithtroop01f"));
        DestroyObject(GetObjectByTag("savagef"));
        DestroyObject(GetObjectByTag("strike_leaderf"));
        DestroyObject(GetObjectByTag("slem_wookf"));
        DestroyObject(GetObjectByTag("slem_trandof"));
        DestroyObject(GetObjectByTag("terenf"));
         DestroyObject(GetObjectByTag("doc_selkf"));
         DestroyObject(GetObjectByTag("drdwarczf"));
        DestroyObject(GetObjectByTag("drdwarczf2"));
        DestroyObject(GetObjectByTag("gg2"));
        DestroyObject(GetObjectByTag("gg1"));
       
      
        }
     if ( (nJournalEntry >= 0)  && (!GetLoadFromSaveGame() ) && (!GetIsObjectValid(GetObjectByTag("civ1") ) ) ) 
    {
   //     AssignCommand(oDoor,ActionOpenDoor(oDoor)) ;
    //     AssignCommand(oDoor2,ActionOpenDoor(oDoor2));
      //          AssignCommand(oDoor2,ActionOpenDoor(oDoor3));
        
                   UT_CreateObject(OBJECT_TYPE_CREATURE, "civ1", lSpawn);
      
        UT_CreateObject(OBJECT_TYPE_CREATURE, "civ2", lSpawn2);
        UT_CreateObject(OBJECT_TYPE_CREATURE, "civ3", lSpawn3);
        UT_CreateObject(OBJECT_TYPE_CREATURE, "civ4", lSpawn4);
        UT_CreateObject(OBJECT_TYPE_CREATURE, "civ5", lSpawn5);
        UT_CreateObject(OBJECT_TYPE_CREATURE, "civ6", lSpawn6);
      
        }
    
    if (nJournalEntry >= 65)  {
        
        ActionEquipMostDamagingRanged(civ1);
                ActionEquipMostDamagingRanged(civ2);       
              ActionEquipMostDamagingRanged(civ3);        
                ActionEquipMostDamagingRanged(civ4);
                ActionEquipMostDamagingRanged(civ5);
                ActionEquipMostDamagingRanged(civ6);
        
        
        }

    
    
    
     if ( (nJournalEntry >= 70)  && (!GetLoadFromSaveGame() ) && (!GetIsObjectValid(GetObjectByTag("slem_kid") ) ) ) 
    {
        AssignCommand(oDoor,ActionOpenDoor(oDoor)) ;
         AssignCommand(oDoor2,ActionOpenDoor(oDoor2));
        AssignCommand(oDoor2,ActionOpenDoor(oDoor3));
        
        
                	ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectHeal(GetMaxHitPoints(civ1)), civ1);
        ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectHeal(GetMaxHitPoints(civ2)), civ2);
        ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectHeal(GetMaxHitPoints(civ3)), civ3);
        ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectHeal(GetMaxHitPoints(civ4)), civ4);
        ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectHeal(GetMaxHitPoints(civ5)), civ5);
        ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectHeal(GetMaxHitPoints(civ6)), civ6);
             
      
        UT_CreateObject(OBJECT_TYPE_CREATURE, "civ7", lSpawn2);
        UT_CreateObject(OBJECT_TYPE_CREATURE, "civ7", lSpawn3);
        UT_CreateObject(OBJECT_TYPE_CREATURE, "civ7", lSpawn4);
        UT_CreateObject(OBJECT_TYPE_CREATURE, "civ7", lSpawn5);
        UT_CreateObject(OBJECT_TYPE_CREATURE, "civ7", lSpawn6);
        UT_CreateObject(OBJECT_TYPE_CREATURE, "civ7", lSpawn7);
         UT_CreateObject(OBJECT_TYPE_CREATURE, "slem_kid", lSpawn1);
        }
    
}

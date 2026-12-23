#include "k_inc_utility"

void SpawnRandomCreature(int nUTC, int nLoc, location s1, location s2, location s3, location s4)
{
    string sResRef;
    location target;

    // Ensure nLoc is 1-4 for standard spawns to avoid defaulting to (0,0,0)
    if (nLoc == 1) target = s1;
    else if (nLoc == 2) target = s2;
    else if (nLoc == 3) target = s3;
    else target = s4; // Defaulting 0 or 4 to the fourth spawn point

    if (nUTC == 0)
    {
        DelayCommand(2.5, UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_ambusher", Location(Vector(0.0, 0.0, 0.0), 0.0)));
        return;
    }

    switch (nUTC)
    {
        case 1:  
            sResRef = "ar_zerk";
            // Spawn additional squad members alongside the primary ResRef
            UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_gunner", target);
            UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_stim", target);
            break;
        case 2:  sResRef = "ar_boma";      break;
        case 3:  sResRef = "ar_grenades";  break;
        case 4:  sResRef = "ar_replica";   break;
        case 5:  sResRef = "ar_zakkeg";    break;
        case 6:  sResRef = "ar_priestess"; break;
        case 7:  sResRef = "ar_echani";    break;
        case 8:  sResRef = "ar_marauder";  break;
        case 9:  sResRef = "ar_jugg";      break;
        case 10: sResRef = "ar_bantha";    break;
        case 11: sResRef = "ar_rancor";    break;
        case 12: sResRef = "ar_thermal";   break;
        case 13: sResRef = "ar_czprobe";   break;
        case 14: sResRef = "ar_gg";        break;
        case 15: sResRef = "ar_alchem";    break;
    }

    if (nUTC == 12)
    {
        UT_CreateObject(OBJECT_TYPE_CREATURE, sResRef, target);
        UT_CreateObject(OBJECT_TYPE_CREATURE, sResRef, target);
        UT_CreateObject(OBJECT_TYPE_CREATURE, sResRef, target);
    }
    else
    {
        UT_CreateObject(OBJECT_TYPE_CREATURE, sResRef, target);
    }
}

void main()
{
    
    
    int WaveNum = GetGlobalNumber("SLEM_WAVE");
    int NewWave = WaveNum + 1;
    SetGlobalNumber("SLEM_WAVE", NewWave);

    SendMessageToPC(GetFirstPC(), "Wave: " + IntToString(NewWave));
    
    
    // Syntax for the function: SetCustomToken(int iTokenToSet, string sMessage)
    SetCustomToken(11380, IntToString(NewWave));


    location spawn1 = Location(Vector(-8.1, 22.29, 0.0), 160.0);
    location spawn2 = Location(Vector(19.5, 5.7, 0.0), -260.0);
    location spawn3 = Location(Vector(-1.9, -20.1, 0.0), 13.0);
    location spawn4 = Location(Vector(-26.45, -6.86, 0.0), -65.0);
    location arenacenter = Location(Vector(0.0, 0.0, 0.0), 0.0);
    location kraytspawn = Location(Vector(-4.1, 11.29, 0.0), 0.0);
    
    location trap1 = Location(Vector(-4.15, 18.65, 0.0), 0.0);
    location trap2 = Location(Vector(-22.49, -0.10, 0.0), 0.0);
    location trap3 = Location(Vector(-3.97, -15.55, 0.0), 0.0);
    location trap4 = Location(Vector(15.04, 0.16, 0.0), 0.0);
    
    object smoke1 = GetObjectByTag("ar_smoke1");
        object smoke2 = GetObjectByTag("ar_smoke2");
        object smoke3 = GetObjectByTag("ar_smoke3");
        object smoke4 = GetObjectByTag("ar_smoke4");
    
    int nEnabled;
    
    object lava1 = GetObjectByTag("ar_lava1");
    object lava2 = GetObjectByTag("ar_lava2");
    object lava3 = GetObjectByTag("ar_lava3");
    object lava4 = GetObjectByTag("ar_lava4");
    
    object lavamine1 = GetObjectByTag("lavatrap1");
        object lavamine2 = GetObjectByTag("lavatrap2");
    
        object lavamine3 = GetObjectByTag("lavatrap3");
    
        object lavamine4 = GetObjectByTag("lavatrap4");
        object oMineController1 = GetObjectByTag("slem_ar_mines1");
        object oMineController2 = GetObjectByTag("slem_ar_mines2");
        object oMineController3 = GetObjectByTag("slem_ar_mines3");
        object oMineController4 = GetObjectByTag("slem_ar_mines4");
    
    
    
    int lavacheck1 = Random(3);
        int lavacheck2 = Random(3);
        int lavacheck3 = Random(3);
        int lavacheck4 = Random(3);
  
    
    DestroyObject(GetObjectByTag("ar_krayt"), 0.0, TRUE, 0.0);
    
    //create smoke
   if ( (lavacheck1 == 0) && (!GetIsObjectValid(smoke1) ) && (GetLocalBoolean(oMineController1, nEnabled) == FALSE) ) UT_CreateObject(OBJECT_TYPE_PLACEABLE, "ar_smoke1", trap1);
   	    if ( (lavacheck2 == 0) && (!GetIsObjectValid(smoke2) ) && (GetLocalBoolean(oMineController2, nEnabled) == FALSE) ) UT_CreateObject(OBJECT_TYPE_PLACEABLE, "ar_smoke2", trap2);
       if ( (lavacheck3 == 0) && (!GetIsObjectValid(smoke3) ) && (GetLocalBoolean(oMineController3, nEnabled) == FALSE) ) UT_CreateObject(OBJECT_TYPE_PLACEABLE, "ar_smoke3", trap3);
       if ( (lavacheck4 == 0) && (!GetIsObjectValid(smoke4) ) && (GetLocalBoolean(oMineController4, nEnabled) == FALSE)) UT_CreateObject(OBJECT_TYPE_PLACEABLE, "ar_smoke4", trap4);
    
    //smoke becomes lava
    
 if ( (GetIsObjectValid(smoke1)) && (!GetIsObjectValid(lava1) ) ) 
    { UT_CreateObject(OBJECT_TYPE_PLACEABLE, "ar_lava1", trap1);
      //  ChangeToStandardFaction(lavamine1, 3);  
SetLocalBoolean(oMineController1, nEnabled, TRUE);
    
        }
 if ( (GetIsObjectValid(smoke2)) && (!GetIsObjectValid(lava2) ) ) 
    {UT_CreateObject(OBJECT_TYPE_PLACEABLE, "ar_lava2", trap2);
                //ChangeToStandardFaction(lavamine2, 3);
        SetLocalBoolean(oMineController2, nEnabled, TRUE);
        
        
        }
   if ( (GetIsObjectValid(smoke3)) && (!GetIsObjectValid(lava3) ) ) 
    {UT_CreateObject(OBJECT_TYPE_PLACEABLE, "ar_lava3", trap3);
                //ChangeToStandardFaction(lavamine3, 3);
        SetLocalBoolean(oMineController3, nEnabled, TRUE);
        
        
        }
      if ( (GetIsObjectValid(smoke4)) && (!GetIsObjectValid(lava4) ) ) 
    { UT_CreateObject(OBJECT_TYPE_PLACEABLE, "ar_lava4", trap4);
            //ChangeToStandardFaction(lavamine4, 3);
        SetLocalBoolean(oMineController4, nEnabled, TRUE);
        
        
    }
    
    //delete lava and smoke
   if ( (GetIsObjectValid(smoke1)) && (GetIsObjectValid(lava1) ) ) 
    {
        DestroyObject(smoke1);
     DestroyObject(lava1);
                //ChangeToStandardFaction(lavamine1, STANDARD_FACTION_NEUTRAL);
        SetLocalBoolean(oMineController1, nEnabled, FALSE);
        
        }
    
       if ( (GetIsObjectValid(smoke2)) && (GetIsObjectValid(lava2) ) ) 
    {
        DestroyObject(smoke2);
     DestroyObject(lava2);
                SetLocalBoolean(oMineController2, nEnabled, FALSE);
        
                      //  ChangeToStandardFaction(lavamine2, STANDARD_FACTION_NEUTRAL);
        
        }


     if ( (GetIsObjectValid(smoke3)) && (GetIsObjectValid(lava3) ) ) 
    {
        DestroyObject(smoke3);
     DestroyObject(lava3);
                SetLocalBoolean(oMineController3, nEnabled, FALSE);
        
                       // ChangeToStandardFaction(lavamine3, STANDARD_FACTION_NEUTRAL);
        
        }
        if ( (GetIsObjectValid(smoke4)) && (GetIsObjectValid(lava4) ) ) 
    {
        DestroyObject(smoke4);
     DestroyObject(lava4);
                SetLocalBoolean(oMineController4, nEnabled, FALSE);
        
                      //  ChangeToStandardFaction(lavamine4, STANDARD_FACTION_NEUTRAL);
        
        } 
    
   
    
        
    

    // Roll 1-4 to ensure an outer spawn is always chosen
    int nLoc1 = Random(4) + 1;
    int nLoc2 = Random(4) + 1;
    int nLoc3 = Random(4) + 1;
    int nLoc4 = Random(4) + 1;

    int nUTC1 = Random(16);
    int nUTC2 = Random(16);
    int nUTC3 = Random(16);
    int nUTC4 = Random(16);
    
if (NewWave != 30){
    SpawnRandomCreature(nUTC1, nLoc1, spawn1, spawn2, spawn3, spawn4);
    SpawnRandomCreature(nUTC2, nLoc2, spawn1, spawn2, spawn3, spawn4);
    SpawnRandomCreature(nUTC3, nLoc3, spawn1, spawn2, spawn3, spawn4);
    SpawnRandomCreature(nUTC4, nLoc4, spawn1, spawn2, spawn3, spawn4);
        }
    else 
    	{
        
    UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_krayt", kraytspawn);
        }

}
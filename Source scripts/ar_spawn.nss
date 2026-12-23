
#include "k_inc_utility"

void main()
{
    int WaveNum = GetGlobalNumber("SLEM_WAVE");
  //  int StatBuff = (WaveNum * 0.25);
    
    location spawn1 = Location(Vector(-8.1, 22.29, 0.0), 160.0);
    location spawn2 = Location(Vector(19.5, 5.7, 0.0), -260.0);
    location spawn3 = Location(Vector(-1.9, -20.1, 0.0), 13.0);
    location spawn4 = Location(Vector(-26.45, -6.86, 0.0), -65.0);
    location arenacenter = Location(Vector(0.0, 0.0, 0.0), 0.0);
  //  effect BuffDex = EffectAbilityIncrease(ABILITY_DEXTERITY, StatBuff);
    
      // Random(5) generates a number from 0 to 4. Add 1 to get a roll from 1 to 5.
    int nRandomUTC = Random(15);
    int nRandomUTC2 = Random(15);
     int nRandomUTC3 = Random(15);
     int nRandomUTC4 = Random(15);
     int nRandomUTC5 = Random(15);
     int nRandomUTC6 = Random(15);
    
    int nRandomLoc = Random(5);
    int nRandomLoc2 = Random(5);
    int nRandomLoc3 = Random(5);
    int nRandomLoc4 = Random(5);
    int nRandomLoc5 = Random(5);
    int nRandomLoc6 = Random(5);
  
    
//    object zerk = GetObjectByTag("ar_zerk");
    
     if (nRandomUTC == 1)
    {
        if (nRandomLoc == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_zerk", spawn1);
            
            }
        else if (nRandomLoc == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_zerk", spawn2);
            
            }
         else if (nRandomLoc == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_zerk", spawn3);
            }
         else if (nRandomLoc == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_zerk", spawn4);
            }
        
        }
     else if (nRandomUTC == 2)
    {
         if (nRandomLoc == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_boma", spawn1);
            
            }
        else if (nRandomLoc == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_boma", spawn2);
            
            }
         else if (nRandomLoc == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_boma", spawn3);
            }
         else if (nRandomLoc == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_boma", spawn4);
            }
        }
     else if (nRandomUTC == 3)
    {
         if (nRandomLoc == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_grenades", spawn1);
            
            }
        else if (nRandomLoc == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_grenades", spawn2);
            
            }
         else if (nRandomLoc == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_grenades", spawn3);
            }
         else if (nRandomLoc == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_grenades", spawn4);
            }
        }
     else if (nRandomUTC == 4)
    {
         if (nRandomLoc == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_replica", spawn1);
            
            }
        else if (nRandomLoc == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_replica", spawn2);
            
            }
         else if (nRandomLoc == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_replica", spawn3);
            }
         else if (nRandomLoc == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_replica", spawn4);
            }
        }
     else if (nRandomUTC == 5)
    {
         if (nRandomLoc == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_zakkeg", spawn1);
            
            }
        else if (nRandomLoc == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_zakkeg", spawn2);
            
            }
         else if (nRandomLoc == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_zakkeg", spawn3);
            }
         else if (nRandomLoc == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_zakkeg", spawn4);
            }
        }
     else if (nRandomUTC == 6)
    {
          if (nRandomLoc == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_priestess", spawn1);
            
            }
        else if (nRandomLoc == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_priestess", spawn2);
            
            }
         else if (nRandomLoc == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_priestess", spawn3);
            }
         else if (nRandomLoc == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_priestess", spawn4);
            }
        
        }
     else if (nRandomUTC == 7)
    {
          if (nRandomLoc == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_echani", spawn1);
            
            }
        else if (nRandomLoc == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_echani", spawn2);
            
            }
         else if (nRandomLoc == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_echani", spawn3);
            }
         else if (nRandomLoc == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_echani", spawn4);
            }
        }
     else if (nRandomUTC == 8)
    {
          if (nRandomLoc == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_marauder", spawn1);
            
            }
        else if (nRandomLoc == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_marauder", spawn2);
            
            }
         else if (nRandomLoc == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_marauder", spawn3);
            }
         else if (nRandomLoc == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_marauder", spawn4);
            }
        }
     else if (nRandomUTC == 9)
    {
          if (nRandomLoc == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_jugg", spawn1);
            
            }
        else if (nRandomLoc == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_jugg", spawn2);
            
            }
         else if (nRandomLoc == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_jugg", spawn3);
            }
         else if (nRandomLoc == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_jugg", spawn4);
            }
        }
     else if (nRandomUTC == 10)
    {  
        if (nRandomLoc == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_bantha", spawn1);
            
            }
        else if (nRandomLoc == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_bantha", spawn2);
            
            }
         else if (nRandomLoc == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_bantha", spawn3);
            }
         else if (nRandomLoc == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_bantha", spawn4);
            }
        }
     else if (nRandomUTC == 11)
    {
          if (nRandomLoc == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_rancor", spawn1);
            
            }
        else if (nRandomLoc == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_rancor", spawn2);
            
            }
         else if (nRandomLoc == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_rancor", spawn3);
            }
         else if (nRandomLoc == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_rancor", spawn4);
            }
        }
     else if (nRandomUTC == 12)
    {
          if (nRandomLoc == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn1);
            UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn1);
            UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn1);

            
            }
        else if (nRandomLoc == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn2);
            UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn2);
            UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn2);
            
            }
         else if (nRandomLoc == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn3);
            UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn3);
            UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn3);
            }
         else if (nRandomLoc == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn4);
            UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn4);
            UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn4);
            }
        }
     else if (nRandomUTC == 13)
    {
          if (nRandomLoc == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_czprobe", spawn1);
            
            }
        else if (nRandomLoc == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_czprobe", spawn2);
            
            }
         else if (nRandomLoc == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_czprobe", spawn3);
            }
         else if (nRandomLoc == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_czprobe", spawn4);
            }
        }
     else if (nRandomUTC == 14)
    {
          if (nRandomLoc == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_gg", spawn1);
            
            }
        else if (nRandomLoc == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_gg", spawn2);
            
            }
         else if (nRandomLoc == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_gg", spawn3);
            }
         else if (nRandomLoc == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_gg", spawn4);
            }
        }
       else if (nRandomUTC == 0) //Mando Ambusher
    {
        
      DelayCommand(2.5, UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_ambusher", arenacenter));
        
        }
    
      if (nRandomUTC2 == 1)
    {
        if (nRandomLoc2 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_zerk", spawn1);
            
            }
        else if (nRandomLoc2 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_zerk", spawn2);
            
            }
         else if (nRandomLoc2 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_zerk", spawn3);
            }
         else if (nRandomLoc2 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_zerk", spawn4);
            }
        
        }
     else if (nRandomUTC2 == 2)
    {
         if (nRandomLoc2 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_boma", spawn1);
            
            }
        else if (nRandomLoc2 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_boma", spawn2);
            
            }
         else if (nRandomLoc2 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_boma", spawn3);
            }
         else if (nRandomLoc2 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_boma", spawn4);
            }
        }
     else if (nRandomUTC2 == 3)
    {
         if (nRandomLoc2 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_grenades", spawn1);
            
            }
        else if (nRandomLoc2 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_grenades", spawn2);
            
            }
         else if (nRandomLoc2 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_grenades", spawn3);
            }
         else if (nRandomLoc2 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_grenades", spawn4);
            }
        }
     else if (nRandomUTC2 == 4)
    {
         if (nRandomLoc2 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_replica", spawn1);
            
            }
        else if (nRandomLoc2 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_replica", spawn2);
            
            }
         else if (nRandomLoc2 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_replica", spawn3);
            }
         else if (nRandomLoc2 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_replica", spawn4);
            }
        }
     else if (nRandomUTC2 == 5)
    {
         if (nRandomLoc2 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_zakkeg", spawn1);
            
            }
        else if (nRandomLoc2 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_zakkeg", spawn2);
            
            }
         else if (nRandomLoc2 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_zakkeg", spawn3);
            }
         else if (nRandomLoc2 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_zakkeg", spawn4);
            }
        }
     else if (nRandomUTC2 == 6)
    {
          if (nRandomLoc2 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_priestess", spawn1);
            
            }
        else if (nRandomLoc2 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_priestess", spawn2);
            
            }
         else if (nRandomLoc2 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_priestess", spawn3);
            }
         else if (nRandomLoc2 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_priestess", spawn4);
            }
        
        }
     else if (nRandomUTC2 == 7)
    {
          if (nRandomLoc2 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_echani", spawn1);
            
            }
        else if (nRandomLoc2 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_echani", spawn2);
            
            }
         else if (nRandomLoc2 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_echani", spawn3);
            }
         else if (nRandomLoc2 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_echani", spawn4);
            }
        }
     else if (nRandomUTC2 == 8)
    {
          if (nRandomLoc2 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_marauder", spawn1);
            
            }
        else if (nRandomLoc2 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_marauder", spawn2);
            
            }
         else if (nRandomLoc2 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_marauder", spawn3);
            }
         else if (nRandomLoc2 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_marauder", spawn4);
            }
        }
     else if (nRandomUTC2 == 9)
    {
          if (nRandomLoc2 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_jugg", spawn1);
            
            }
        else if (nRandomLoc2 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_jugg", spawn2);
            
            }
         else if (nRandomLoc2 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_jugg", spawn3);
            }
         else if (nRandomLoc2 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_jugg", spawn4);
            }
        }
     else if (nRandomUTC2 == 10)
    {  
        if (nRandomLoc2 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_bantha", spawn1);
            
            }
        else if (nRandomLoc2 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_bantha", spawn2);
            
            }
         else if (nRandomLoc2 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_bantha", spawn3);
            }
         else if (nRandomLoc2 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_bantha", spawn4);
            }
        }
     else if (nRandomUTC2 == 11)
    {
          if (nRandomLoc2 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_rancor", spawn1);
            
            }
        else if (nRandomLoc2 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_rancor", spawn2);
            
            }
         else if (nRandomLoc2 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_rancor", spawn3);
            }
         else if (nRandomLoc2 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_rancor", spawn4);
            }
        }
     else if (nRandomUTC2 == 12)
    {
          if (nRandomLoc2 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn1);
            UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn1);
            UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn1);

            
            }
        else if (nRandomLoc2 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn2);
            UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn2);
            UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn2);
            
            }
         else if (nRandomLoc2 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn3);
            UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn3);
            UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn3);
            }
         else if (nRandomLoc2 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn4);
            UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn4);
            UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn4);
            }
        }
     else if (nRandomUTC2 == 13)
    {
          if (nRandomLoc2 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_czprobe", spawn1);
            
            }
        else if (nRandomLoc2 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_czprobe", spawn2);
            
            }
         else if (nRandomLoc2 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_czprobe", spawn3);
            }
         else if (nRandomLoc2 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_czprobe", spawn4);
            }
        }
     else if (nRandomUTC2 == 14)
    {
          if (nRandomLoc2 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_gg", spawn1);
            
            }
        else if (nRandomLoc2 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_gg", spawn2);
            
            }
         else if (nRandomLoc2 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_gg", spawn3);
            }
         else if (nRandomLoc2 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_gg", spawn4);
            }
        }
       else if (nRandomUTC2 == 0) //Mando Ambusher
    {
        
      DelayCommand(2.5, UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_ambusher", arenacenter));
        
        }
    
      if (nRandomUTC3 == 1)
    {
        if (nRandomLoc3 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_zerk", spawn1);
            
            }
        else if (nRandomLoc3 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_zerk", spawn2);
            
            }
         else if (nRandomLoc3 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_zerk", spawn3);
            }
         else if (nRandomLoc3 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_zerk", spawn4);
            }
        
        }
     else if (nRandomUTC3 == 2)
    {
         if (nRandomLoc3 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_boma", spawn1);
            
            }
        else if (nRandomLoc3 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_boma", spawn2);
            
            }
         else if (nRandomLoc3 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_boma", spawn3);
            }
         else if (nRandomLoc3 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_boma", spawn4);
            }
        }
     else if (nRandomUTC3 == 3)
    {
         if (nRandomLoc3 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_grenades", spawn1);
            
            }
        else if (nRandomLoc3 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_grenades", spawn2);
            
            }
         else if (nRandomLoc3 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_grenades", spawn3);
            }
         else if (nRandomLoc3 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_grenades", spawn4);
            }
        }
     else if (nRandomUTC3 == 4)
    {
         if (nRandomLoc3 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_replica", spawn1);
            
            }
        else if (nRandomLoc3 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_replica", spawn2);
            
            }
         else if (nRandomLoc3 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_replica", spawn3);
            }
         else if (nRandomLoc3 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_replica", spawn4);
            }
        }
     else if (nRandomUTC3 == 5)
    {
         if (nRandomLoc3 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_zakkeg", spawn1);
            
            }
        else if (nRandomLoc3 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_zakkeg", spawn2);
            
            }
         else if (nRandomLoc3 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_zakkeg", spawn3);
            }
         else if (nRandomLoc3 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_zakkeg", spawn4);
            }
        }
     else if (nRandomUTC3 == 6)
    {
          if (nRandomLoc3 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_priestess", spawn1);
            
            }
        else if (nRandomLoc3 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_priestess", spawn2);
            
            }
         else if (nRandomLoc3 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_priestess", spawn3);
            }
         else if (nRandomLoc3 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_priestess", spawn4);
            }
        
        }
     else if (nRandomUTC3 == 7)
    {
          if (nRandomLoc3 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_echani", spawn1);
            
            }
        else if (nRandomLoc3 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_echani", spawn2);
            
            }
         else if (nRandomLoc3 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_echani", spawn3);
            }
         else if (nRandomLoc3 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_echani", spawn4);
            }
        }
     else if (nRandomUTC3 == 8)
    {
          if (nRandomLoc3 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_marauder", spawn1);
            
            }
        else if (nRandomLoc3 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_marauder", spawn2);
            
            }
         else if (nRandomLoc3 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_marauder", spawn3);
            }
         else if (nRandomLoc3 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_marauder", spawn4);
            }
        }
     else if (nRandomUTC3 == 9)
    {
          if (nRandomLoc3 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_jugg", spawn1);
            
            }
        else if (nRandomLoc3 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_jugg", spawn2);
            
            }
         else if (nRandomLoc3 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_jugg", spawn3);
            }
         else if (nRandomLoc3 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_jugg", spawn4);
            }
        }
     else if (nRandomUTC3 == 10)
    {  
        if (nRandomLoc3 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_bantha", spawn1);
            
            }
        else if (nRandomLoc3 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_bantha", spawn2);
            
            }
         else if (nRandomLoc3 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_bantha", spawn3);
            }
         else if (nRandomLoc3 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_bantha", spawn4);
            }
        }
     else if (nRandomUTC3 == 11)
    {
          if (nRandomLoc3 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_rancor", spawn1);
            
            }
        else if (nRandomLoc3 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_rancor", spawn2);
            
            }
         else if (nRandomLoc3 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_rancor", spawn3);
            }
         else if (nRandomLoc3 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_rancor", spawn4);
            }
        }
     else if (nRandomUTC3 == 12)
    {
          if (nRandomLoc3 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn1);
            UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn1);
            UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn1);

            
            }
        else if (nRandomLoc3 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn2);
            UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn2);
            UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn2);
            
            }
         else if (nRandomLoc3 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn3);
            UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn3);
            UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn3);
            }
         else if (nRandomLoc3 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn4);
            UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn4);
            UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn4);
            }
        }
     else if (nRandomUTC3 == 13)
    {
          if (nRandomLoc3 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_czprobe", spawn1);
            
            }
        else if (nRandomLoc3 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_czprobe", spawn2);
            
            }
         else if (nRandomLoc3 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_czprobe", spawn3);
            }
         else if (nRandomLoc3 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_czprobe", spawn4);
            }
        }
     else if (nRandomUTC3 == 14)
    {
          if (nRandomLoc3 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_gg", spawn1);
            
            }
        else if (nRandomLoc3 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_gg", spawn2);
            
            }
         else if (nRandomLoc3 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_gg", spawn3);
            }
         else if (nRandomLoc3 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_gg", spawn4);
            }
        }
      else if (nRandomUTC3 == 0) //Mando Ambusher
    {
        
      DelayCommand(2.5, UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_ambusher", arenacenter));
        
        }
    
    if (nRandomUTC4 == 1)
    {
        if (nRandomLoc4 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_zerk", spawn1);
            
            }
        else if (nRandomLoc4 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_zerk", spawn2);
            
            }
         else if (nRandomLoc4 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_zerk", spawn3);
            }
         else if (nRandomLoc4 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_zerk", spawn4);
            }
        
        }
     else if (nRandomUTC4 == 2)
    {
         if (nRandomLoc4 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_boma", spawn1);
            
            }
        else if (nRandomLoc4 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_boma", spawn2);
            
            }
         else if (nRandomLoc4 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_boma", spawn3);
            }
         else if (nRandomLoc4 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_boma", spawn4);
            }
        }
     else if (nRandomUTC4 == 3)
    {
         if (nRandomLoc4 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_grenades", spawn1);
            
            }
        else if (nRandomLoc4 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_grenades", spawn2);
            
            }
         else if (nRandomLoc4 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_grenades", spawn3);
            }
         else if (nRandomLoc4 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_grenades", spawn4);
            }
        }
     else if (nRandomUTC4 == 4)
    {
         if (nRandomLoc4 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_replica", spawn1);
            
            }
        else if (nRandomLoc4 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_replica", spawn2);
            
            }
         else if (nRandomLoc4 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_replica", spawn3);
            }
         else if (nRandomLoc4 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_replica", spawn4);
            }
        }
     else if (nRandomUTC4 == 5)
    {
         if (nRandomLoc4 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_zakkeg", spawn1);
            
            }
        else if (nRandomLoc4 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_zakkeg", spawn2);
            
            }
         else if (nRandomLoc4 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_zakkeg", spawn3);
            }
         else if (nRandomLoc4 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_zakkeg", spawn4);
            }
        }
     else if (nRandomUTC4 == 6)
    {
          if (nRandomLoc4 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_priestess", spawn1);
            
            }
        else if (nRandomLoc4 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_priestess", spawn2);
            
            }
         else if (nRandomLoc4 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_priestess", spawn3);
            }
         else if (nRandomLoc4 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_priestess", spawn4);
            }
        
        }
     else if (nRandomUTC4 == 7)
    {
          if (nRandomLoc4 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_echani", spawn1);
            
            }
        else if (nRandomLoc4 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_echani", spawn2);
            
            }
         else if (nRandomLoc4 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_echani", spawn3);
            }
         else if (nRandomLoc4 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_echani", spawn4);
            }
        }
     else if (nRandomUTC4 == 8)
    {
          if (nRandomLoc4 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_marauder", spawn1);
            
            }
        else if (nRandomLoc4 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_marauder", spawn2);
            
            }
         else if (nRandomLoc4 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_marauder", spawn3);
            }
         else if (nRandomLoc4 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_marauder", spawn4);
            }
        }
     else if (nRandomUTC4 == 9)
    {
          if (nRandomLoc4 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_jugg", spawn1);
            
            }
        else if (nRandomLoc4 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_jugg", spawn2);
            
            }
         else if (nRandomLoc4 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_jugg", spawn3);
            }
         else if (nRandomLoc4 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_jugg", spawn4);
            }
        }
     else if (nRandomUTC4 == 10)
    {  
        if (nRandomLoc4 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_bantha", spawn1);
            
            }
        else if (nRandomLoc4 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_bantha", spawn2);
            
            }
         else if (nRandomLoc4 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_bantha", spawn3);
            }
         else if (nRandomLoc4 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_bantha", spawn4);
            }
        }
     else if (nRandomUTC4 == 11)
    {
          if (nRandomLoc4 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_rancor", spawn1);
            
            }
        else if (nRandomLoc4 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_rancor", spawn2);
            
            }
         else if (nRandomLoc4 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_rancor", spawn3);
            }
         else if (nRandomLoc4 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_rancor", spawn4);
            }
        }
     else if (nRandomUTC4 == 12)
    {
          if (nRandomLoc4 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn1);
            UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn1);
            UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn1);

            
            }
        else if (nRandomLoc4 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn2);
            UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn2);
            UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn2);
            
            }
         else if (nRandomLoc4 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn3);
            UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn3);
            UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn3);
            }
         else if (nRandomLoc4 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn4);
            UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn4);
            UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_thermal", spawn4);
            }
        }
     else if (nRandomUTC4 == 13)
    {
          if (nRandomLoc4 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_czprobe", spawn1);
            
            }
        else if (nRandomLoc4 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_czprobe", spawn2);
            
            }
         else if (nRandomLoc4 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_czprobe", spawn3);
            }
         else if (nRandomLoc4 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_czprobe", spawn4);
            }
        }
     else if (nRandomUTC4 == 14)
    {
          if (nRandomLoc4 == 1)
        {
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_gg", spawn1);
            
            }
        else if (nRandomLoc4 == 2)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_gg", spawn2);
            
            }
         else if (nRandomLoc4 == 3)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_gg", spawn3);
            }
         else if (nRandomLoc4 == 4)
        {
              UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_gg", spawn4);
            }
        }
       else if (nRandomUTC4 == 0) //Mando Ambusher
    {
        
      DelayCommand(2.5, UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_ambusher", arenacenter));
        
        }
 
    
    
   // UT_CreateObject(OBJECT_TYPE_CREATURE, "bloodaxe_evil", spawn1);
  //   UT_CreateObject(OBJECT_TYPE_CREATURE, "bloodaxe_evil", spawn2);
//  UT_CreateObject(OBJECT_TYPE_CREATURE, "bloodaxe_evil", spawn3);
//UT_CreateObject(OBJECT_TYPE_CREATURE, "bloodaxe_evil", spawn4);
 //   UT_CreateObject(OBJECT_TYPE_CREATURE, "bloodaxe_evil", arenacenter);
    
   
    
    
    
}

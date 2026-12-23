
#include "k_inc_utility"

void main()
{

  //  int StatBuff = (WaveNum * 0.25);
    
    location spawn1 = Location(Vector(-1.4, 4.79, 0.0), 20.0);
    location spawn2 = Location(Vector(1.4, -4.79, 0.0), 200.0);
    location spawn3 = Location(Vector(3.8, 1.6, 0.0), -70.0);
    location spawn4 = Location(Vector(-3.8, -1.6, 0.0), 110.0);
    location arenacenter = Location(Vector(0.0, 0.0, 0.0), 0.0);
  //  effect BuffDex = EffectAbilityIncrease(ABILITY_DEXTERITY, StatBuff);
    
      // Random(5) generates a number from 0 to 4. Add 1 to get a roll from 1 to 5.
  
                UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_turret1", spawn1);
                    UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_turret2", spawn2);
    
                    UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_turret3", spawn3);
    
                    UT_CreateObject(OBJECT_TYPE_CREATURE, "ar_turret4", spawn4);
    
            }
        
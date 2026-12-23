

void main() {
    
        int nWave = GetGlobalNumber("SLEM_WAVE");
        object oPlayer = GetPCSpeaker();
    int nReward = (100 * nWave);
    int reset = 0;
    
        GiveGoldToCreature(oPlayer, nReward);
   DelayCommand(1.0,     SetGlobalNumber("SLEM_WAVE", reset));
    
    
	SetGlobalFadeOut(1.0, 0.5);
  //  DestroyObject(OBJECT_SELF, 0.0, 0, 0.0);
	//DelayCommand(1.0,SetGlobalFadeIn(0.7,0.0));
	DelayCommand(2.0,StartNewModule("liv_m99ac", "cantina_ent", "", "", "", "", "", ""));
	
    


    
}

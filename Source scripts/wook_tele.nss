

void main() {
	SetGlobalFadeOut(1.0, 0.5);
   
	DelayCommand(1.0,SetGlobalFadeIn(0.7,0.0));
	StartNewModule("slem25", "cantina_tele", "", "", "", "", "", "");
 
    
   object oGoodbye1;
    object oGoodbye2;
  
oGoodbye1 = GetObjectByTag("slem_wook");
    oGoodbye2 = GetObjectByTag("slem_trandoshan");
    
    DelayCommand(0.1, DestroyObject(oGoodbye1));
    DelayCommand(0.1, DestroyObject(oGoodbye2));

       
    
}

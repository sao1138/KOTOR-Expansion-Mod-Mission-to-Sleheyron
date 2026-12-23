

void main() {
	SetGlobalFadeOut(1.0, 0.5);
   
	DelayCommand(1.0,SetGlobalFadeIn(0.7,0.0));
	StartNewModule("slemf99", "", "", "", "", "", "", "");
 
    
   object oGoodbye1;
   
  
oGoodbye1 = GetObjectByTag("security_chief");

    
    DelayCommand(0.1, DestroyObject(oGoodbye1));


       
    
}

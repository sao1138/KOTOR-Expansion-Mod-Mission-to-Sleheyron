void main()
{

object oGoodbye1;
    object oGoodbye2;
    object oGoodbye3;
   
oGoodbye1 = GetObjectByTag("spectre1");
    oGoodbye2 = GetObjectByTag("spectre2");
    oGoodbye3 = GetObjectByTag("spectre3");
 
    
    
    
SetGlobalFadeOut(0.5, 1.5);
DelayCommand(0.1, DestroyObject(oGoodbye1));
    DelayCommand(0.1, DestroyObject(oGoodbye2));
    DelayCommand(0.1, DestroyObject(oGoodbye3));
    
DelayCommand(0.1,SetGlobalFadeIn(0.1,3.0));

}
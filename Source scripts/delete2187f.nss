void main()
{

object oGoodbye1;
    object oGoodbye2;
    object oGoodbye3;
   
oGoodbye1 = GetObjectByTag("rhendy_f");
    oGoodbye2 = GetObjectByTag("gg1");
    oGoodbye3 = GetObjectByTag("gg2");
 
    
    
    

DelayCommand(0.1, DestroyObject(oGoodbye1));
    DelayCommand(0.1, DestroyObject(oGoodbye2));
    DelayCommand(0.1, DestroyObject(oGoodbye3));


}
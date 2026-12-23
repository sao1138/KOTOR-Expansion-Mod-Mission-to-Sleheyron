void main()
{

object oGoodbye1;
    object oGoodbye2;
    object oGoodbye3;
    object oGoodbye4;
    object oGoodbye5;
   
oGoodbye1 = GetObjectByTag("G_T_TRAPsle1");
    oGoodbye2 = GetObjectByTag("G_T_TRAPsle2");
    oGoodbye3 = GetObjectByTag("G_T_TRAPsle3");
     oGoodbye4 = GetObjectByTag("G_T_TRAPsle4");
     oGoodbye5 = GetObjectByTag("G_T_TRAPsle5");
 
    
    
    

DelayCommand(0.1, DestroyObject(oGoodbye1));
    DelayCommand(0.1, DestroyObject(oGoodbye2));
    DelayCommand(0.1, DestroyObject(oGoodbye3));
    DelayCommand(0.1, DestroyObject(oGoodbye4));
    DelayCommand(0.1, DestroyObject(oGoodbye5));
    


}
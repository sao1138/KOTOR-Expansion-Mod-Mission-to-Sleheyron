void main()
{
ActionPauseConversation();
object oGoodbye1;
    object oGoodbye2;
    object oGoodbye3;
    object oGoodbye4;
    object oGoodbye5;
    object oGoodbye6;
    object oGoodbye7;
      object oGoodbye8;
      object oGoodbye9;
      object oGoodbye10;
    
    
oGoodbye1 = GetObjectByTag("g_darkjedi01");
    oGoodbye2 = GetObjectByTag("slemsithcomm01");
    oGoodbye3 = GetObjectByTag("slemsithcomm02");
    oGoodbye4 = GetObjectByTag("slemsithtroop01"); //silver
    oGoodbye5 = GetObjectByTag("slemsithtroop02"); //red
    
    
    
    oGoodbye6 = GetObjectByTag("slemsithtroop03"); //silver
     oGoodbye7 = GetObjectByTag("slemsithtroop04"); //red 
     oGoodbye8 = GetObjectByTag("slemsithtroop05"); //silver
     oGoodbye9 = GetObjectByTag("slemsithtroop06"); //red
    oGoodbye10 = GetObjectByTag("g_darkjedi02");
    
    
SetGlobalFadeOut(0.5, 1.5);
DelayCommand(0.1, DestroyObject(oGoodbye1));
    DelayCommand(0.1, DestroyObject(oGoodbye2));
    DelayCommand(0.1, DestroyObject(oGoodbye3));
    DelayCommand(0.1, DestroyObject(oGoodbye4));
    DelayCommand(0.1, DestroyObject(oGoodbye5));
    DelayCommand(0.1, DestroyObject(oGoodbye6));
    DelayCommand(0.1, DestroyObject(oGoodbye7));
    DelayCommand(0.1, DestroyObject(oGoodbye8));
    DelayCommand(0.1, DestroyObject(oGoodbye9));
    DelayCommand(0.1, DestroyObject(oGoodbye10));
    
DelayCommand(0.1,SetGlobalFadeIn(0.1,3.0));

}
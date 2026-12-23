void main()
{
ActionPauseConversation();
object oGoodbye1;
    object oGoodbye2;
    object oGoodbye3;
    object oGoodbye4;
    object oGoodbye5;
oGoodbye1 = GetObjectByTag("strike_leader");
    oGoodbye2 = GetObjectByTag("striker1f");
    oGoodbye3 = GetObjectByTag("striker2f");
    oGoodbye4 = GetObjectByTag("striker1m");
    oGoodbye5 = GetObjectByTag("striker2m");
    
    
    
SetGlobalFadeOut(0.5, 1.5);
DelayCommand(0.1, DestroyObject(oGoodbye1));
    DelayCommand(0.1, DestroyObject(oGoodbye2));
    DelayCommand(0.1, DestroyObject(oGoodbye3));
    DelayCommand(0.1, DestroyObject(oGoodbye4));
    DelayCommand(0.1, DestroyObject(oGoodbye5));
DelayCommand(0.1,SetGlobalFadeIn(0.1,3.0));

}
void main()
{
ActionPauseConversation();
object oGoodbye1;
oGoodbye1 = GetObjectByTag("slemsithcomm01");
    object oGoodbye2;
    oGoodbye2 = GetObjectByTag("slemsithtroop01");
    object oGoodbye3;
    oGoodbye3 = GetObjectByTag("slemsithtroop02");
SetGlobalFadeOut(2.0, 2.0);
DelayCommand(1.0, DestroyObject(oGoodbye1));
    DelayCommand(1.0, DestroyObject(oGoodbye2));
    DelayCommand(1.0, DestroyObject(oGoodbye3));
DelayCommand(1.0,SetGlobalFadeIn(1.0,1.0));
ActionResumeConversation();
}
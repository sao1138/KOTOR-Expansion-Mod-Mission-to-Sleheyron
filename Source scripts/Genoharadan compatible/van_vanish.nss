void main()
{
ActionPauseConversation();
object oGoodbye;
oGoodbye = GetObjectByTag("vanessus");
SetGlobalFadeOut(1.0, 0.5);
DelayCommand(1.0, DestroyObject(oGoodbye, 0.0, TRUE));
DelayCommand(1.0,SetGlobalFadeIn(0.7,0.0));
ActionResumeConversation();
}
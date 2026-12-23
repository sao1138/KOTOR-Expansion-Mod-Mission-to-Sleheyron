void main()
{
ActionPauseConversation();
object oGoodbye;
oGoodbye = GetObjectByTag("forcay_flop");
SetGlobalFadeOut(0.2, 0.2);
DelayCommand(0.1, DestroyObject(oGoodbye));
DelayCommand(0.1,SetGlobalFadeIn(0.2,0.2));
ActionResumeConversation();
}
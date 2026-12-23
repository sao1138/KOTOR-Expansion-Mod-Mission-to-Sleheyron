void main()
{
ActionPauseConversation();
object oGoodbye;
oGoodbye = GetObjectByTag("cz_surv");
SetGlobalFadeOut(1.0, 0.5);
DelayCommand(1.0, DestroyObject(oGoodbye));
DelayCommand(2.0, SetGlobalFadeIn(3.0,0.0));
ActionResumeConversation();
}
void main()
{
ActionPauseConversation();
object oGoodbye;
oGoodbye = GetObjectByTag("p_vima_sunrider");
SetGlobalFadeOut(1.0, 0.5);
DelayCommand(1.0, DestroyObject(oGoodbye));
DelayCommand(1.0,SetGlobalFadeIn(0.7,0.0));
ActionResumeConversation();
}
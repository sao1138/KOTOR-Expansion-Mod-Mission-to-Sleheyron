void main()
{
ActionPauseConversation();
object oPlayer = GetPCSpeaker();
ActionPauseConversation();
    
SetGlobalFadeOut(1.0, 7.5);

DelayCommand(1.0,SetGlobalFadeIn(7.5,0.0));
ActionResumeConversation();
    
}
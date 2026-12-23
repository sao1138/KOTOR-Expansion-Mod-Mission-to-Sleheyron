void main()
{
ActionPauseConversation();
object oPlayer = GetPCSpeaker();

SetGlobalFadeOut(1.0, 4.5);
DelayCommand(5.0,ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectDeath(), oPlayer));
DelayCommand(1.0,SetGlobalFadeIn(4.5,0.0));

}
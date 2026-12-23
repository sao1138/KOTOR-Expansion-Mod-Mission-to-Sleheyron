void main()
{
    object oSelf = OBJECT_SELF;
    
    // Small delay to ensure NPC is fully loaded
    DelayCommand(0.5, AssignCommand(oSelf, PlayAnimation(ANIMATION_LOOPING_PAUSE)));
    DelayCommand(1.0, AssignCommand(oSelf, PlayAnimation(ANIMATION_LOOPING_TALK_NORMAL)));
    
    // Also try to run the original spaceman ambient script
    ExecuteScript("k_pman_ambient06", oSelf);
}
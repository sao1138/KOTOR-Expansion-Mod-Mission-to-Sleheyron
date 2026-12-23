void main() {
	
	ActionPauseConversation();
	
	AssignCommand(GetFirstPC(), ClearAllActions());
	
    	SetGlobalFadeOut(0.0, 1.0);
    
	AssignCommand(GetFirstPC(), ActionJumpToObject(GetObjectByTag("lev40_wpjoleeout", 0)));
		SetGlobalFadeIn(0.1, 0.2);
    
	ActionWait(4.0);
	ActionResumeConversation();
}

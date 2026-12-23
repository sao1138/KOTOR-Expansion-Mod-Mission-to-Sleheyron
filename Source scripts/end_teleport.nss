

void main() {
	SetGlobalFadeOut(1.0, 0.5);
    DestroyObject(OBJECT_SELF, 0.0, 0, 0.0);
	DelayCommand(1.0,SetGlobalFadeIn(0.7,0.0));
	StartNewModule("liv_m99ac", "cantina_ent", "", "", "", "", "", "");
	
    


    
}



void main() {
	SetGlobalFadeOut(1.0, 0.5);
   
	DelayCommand(1.0,SetGlobalFadeIn(0.7,0.0));
	StartNewModule("sle_m30aa", "aratech_exit", "", "", "", "", "", "");
    }

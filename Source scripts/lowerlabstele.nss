

void main() {
	SetGlobalFadeOut(1.0, 0.5);
    DestroyObject(OBJECT_SELF, 0.0, 0, 0.0);
	DelayCommand(1.0,SetGlobalFadeIn(0.7,0.0));
	StartNewModule("slem21", "", "", "", "", "", "", "");
object oDoor = GetObjectByTag("Slem23_Dor01");
    SetLocked(oDoor,FALSE);
    AssignCommand(oDoor,ActionCloseDoor(oDoor));
    }

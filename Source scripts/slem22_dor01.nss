

void main() {
	object oPtar_missdoor1 = GetObjectByTag("slem22_dor01", 0);
	AssignCommand(oPtar_missdoor1, ActionOpenDoor(oPtar_missdoor1));
	oPtar_missdoor1 = GetObjectByTag("slem22_dor01", 0);
	AssignCommand(oPtar_missdoor1, ActionOpenDoor(oPtar_missdoor1));
}

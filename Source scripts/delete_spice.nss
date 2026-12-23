void main() {
	object object1 = GetItemPossessedBy(GetFirstPC(), "slem25_spice");
	if (GetIsObjectValid(object1)) {
		DestroyObject(object1, 0.0, 0, 0.0);
	}
}

void main() {
	object object1 = GetItemPossessedBy(GetFirstPC(), "drink1");
	if (GetIsObjectValid(object1)) {
		DestroyObject(object1, 0.0, 0, 0.0);
	}
}

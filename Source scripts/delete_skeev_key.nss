void main() {
	object object1 = GetItemPossessedBy(GetFirstPC(), "skeev_key");
	if (GetIsObjectValid(object1)) {
		DestroyObject(object1, 0.0, 0, 0.0);
	}
}

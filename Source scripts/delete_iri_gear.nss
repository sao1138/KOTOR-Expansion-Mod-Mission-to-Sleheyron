void main() {
	object object1 = GetItemPossessedBy(GetFirstPC(), "iri_gear");
	if (GetIsObjectValid(object1)) {
		DestroyObject(object1, 0.0, 0, 0.0);
	}
}

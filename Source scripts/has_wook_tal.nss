int StartingConditional() {
	int nValid = GetIsObjectValid(GetItemPossessedBy(GetPCSpeaker(), "slem_wook_tal"));
	return nValid;
    
    
    object object1 = GetItemPossessedBy(GetFirstPC(), "slem_wook_tal");
	if (GetIsObjectValid(object1)) {
		DestroyObject(object1, 0.0, 0, 0.0);
	}
}

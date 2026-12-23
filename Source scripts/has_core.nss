int StartingConditional() {
	int nValid = GetIsObjectValid(GetItemPossessedBy(GetPCSpeaker(), "uni_core"));
	return nValid;
}

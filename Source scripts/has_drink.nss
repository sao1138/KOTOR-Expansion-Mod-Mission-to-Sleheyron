int StartingConditional() {
	int nValid = GetIsObjectValid(GetItemPossessedBy(GetPCSpeaker(), "drink1"));
	return nValid;
}

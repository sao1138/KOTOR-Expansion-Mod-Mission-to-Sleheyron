int StartingConditional() {
	int nValid = GetIsObjectValid(GetItemPossessedBy(GetPCSpeaker(), "ar_badge"));
	return nValid;
}

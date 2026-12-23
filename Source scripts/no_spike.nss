int StartingConditional() {
	int nValid = !GetIsObjectValid(GetItemPossessedBy(GetPCSpeaker(), "K_COMPUTER_SPIKE"));
	return nValid;
}

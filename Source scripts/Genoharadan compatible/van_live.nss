int StartingConditional() {
	if (GetGlobalBoolean("VAN_LIVE") == 1) {
		return 1;
	}
	return 0;
}

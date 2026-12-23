void main() {
	SetGlobalNumber("sle_lords", (GetGlobalNumber("sle_lords") + 1));
	SetGlobalBoolean("G_Paz_JustPlayed", 1);
	PlayPazaak(3, "lords_response", 40, 0, OBJECT_INVALID);
}

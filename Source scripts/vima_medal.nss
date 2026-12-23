void main()
{
    object oFS = GetObjectByTag("formal_vima");
    location lVima = Location(Vector(249.20, 133.25, 38.88), 90.0);
    int nVima = GetJournalEntry("slequest");

    if (nVima >= 70 && !GetLoadFromSaveGame() && !GetIsObjectValid(oFS))
    {
        oFS = CreateObject(OBJECT_TYPE_CREATURE, "formal_vima", lVima);
        DelayCommand(0.1, AssignCommand(oFS, ActionPlayAnimation(1, 1.0, 999.0)));
        DelayCommand(8.5, AssignCommand(oFS, SetFacing(270.0)));
    }
}

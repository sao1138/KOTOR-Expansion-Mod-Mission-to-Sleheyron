void main()
{
    object oFS = GetObjectByTag("formal_vima");
    location lVima = Location(Vector(247.10, 133.25, 38.60), 270.0);
    int nVima = GetJournalEntry("slequest");

    if (nVima >= 70 && !GetLoadFromSaveGame())
    {
        if (GetIsObjectValid(oFS))
        {
            DestroyObject(oFS, 0.0, FALSE, 0.0);
        }
        oFS = CreateObject(OBJECT_TYPE_CREATURE, "formal_vima", lVima);
        DelayCommand(0.1, AssignCommand(oFS, ActionPlayAnimation(1, 1.0, 999.0)));
        DelayCommand(16.9, AssignCommand(oFS, SetFacing(90.0)));
    }
}

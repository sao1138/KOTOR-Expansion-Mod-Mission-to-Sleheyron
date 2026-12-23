void main()
{
    object oFS = GetObjectByTag("formal_vima");
    location lSpawn = Location(Vector(249.30, 133.50, 38.94), 90.0);
    int nJournalEntry = GetJournalEntry("slequest");

    if ((nJournalEntry >= 70) && (!GetLoadFromSaveGame()) && GetIsObjectValid(oFS))
    {
        DestroyObject(oFS, 0.0, TRUE);
        oFS = CreateObject(OBJECT_TYPE_CREATURE, "formal_vima", lSpawn, 0);
        DelayCommand(0.1, AssignCommand(oFS, ActionPlayAnimation(ANIMATION_LOOPING_PAUSE2, 1.0, 999.0)));
    }
}

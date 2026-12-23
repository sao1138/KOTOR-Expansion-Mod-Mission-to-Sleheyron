void main()
{
    object oStore = GetObjectByTag("twoebot");
    object oSpeaker = GetPCSpeaker();

    if (GetIsObjectValid(oStore))
    {
        DelayCommand(0.5, OpenStore(oStore, oSpeaker, 0, 0));
    }
}
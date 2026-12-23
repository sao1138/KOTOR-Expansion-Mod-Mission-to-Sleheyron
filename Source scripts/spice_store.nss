void main()
{
    object oStore = GetObjectByTag("spicemeds");
    object oSpeaker = GetPCSpeaker();

    if (GetIsObjectValid(oStore))
    {
        DelayCommand(0.5, OpenStore(oStore, oSpeaker, 0, 0));
    }
}
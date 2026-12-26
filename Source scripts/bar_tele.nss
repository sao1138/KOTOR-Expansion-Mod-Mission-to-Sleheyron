void main()
{
    SetGlobalFadeOut(1.0, 0.5);

    int i;
    for (i = 0; i <= 9; i++)
    {
        RemovePartyMember(i);
    }

    object oGoodbye1 = GetObjectByTag("security_chief");
    DelayCommand(0.1, DestroyObject(oGoodbye1));
    DelayCommand(1.0, SetGlobalFadeIn(0.7, 0.0));
    StartNewModule("slemf99", "", "", "", "", "", "", "");
}

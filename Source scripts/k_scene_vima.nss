void main()
{
    ExecuteScript("k_scene_start", OBJECT_SELF);
    if (GetIsPC(GetEnteringObject()))
    {
        ExecuteScript("vima_medal", OBJECT_SELF);
    }
}

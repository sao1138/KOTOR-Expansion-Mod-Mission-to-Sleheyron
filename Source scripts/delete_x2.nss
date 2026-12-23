void main()
{

object oGoodbye;
oGoodbye = GetObjectByTag("x2_t3m4");
  object  oTarget;
    oTarget = GetObjectByTag("t3m4");

    if (oTarget != OBJECT_INVALID) DelayCommand(0.1, DestroyObject(oGoodbye));

}
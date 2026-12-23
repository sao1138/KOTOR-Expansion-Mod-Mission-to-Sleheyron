void main()
{

object oGoodbye;
object    oGoodbye1 = GetObjectByTag("slem_twilek_f");
object    oGoodbye2 = GetObjectByTag("MusicRoomT021");
object    oGoodbye3 = GetObjectByTag("red_twilek_f");

DelayCommand(1.0, DestroyObject(oGoodbye1));
DelayCommand(1.0, DestroyObject(oGoodbye2));
    DelayCommand(1.0, DestroyObject(oGoodbye3));
}
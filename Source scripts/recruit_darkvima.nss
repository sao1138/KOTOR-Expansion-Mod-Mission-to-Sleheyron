void main()
{
    
    
object oGoodbye;
oGoodbye = GetObjectByTag("p_vimasunrider");
//DelayCommand(1.0, AddPartyMember(7, oGoodbye));

    DestroyObject(oGoodbye);
    
 //   int nForceNPC1 = GetPartyMemberByIndex(8);
//RemoveAvailableNPC(7);
//AddAvailableNPCByTemplate(7, "p_VimaSunrider");
ClearAllActions();
//ShowPartySelectionGUI("rhendy_end", 7, -1 );
    ShowPartySelectionGUI("", 7, 0 );
}
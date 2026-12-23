

void main()
{
    
    object oVima = GetObjectByTag("formal_vima");
    object oPC = GetFirstPC();
        	AssignCommand(oVima, SetFacingPoint(GetPosition(oPC) ));
    
}

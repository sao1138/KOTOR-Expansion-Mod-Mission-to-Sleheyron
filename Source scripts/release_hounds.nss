void main()
{
   object oDoor1 = GetObjectByTag("slem68dor01");
    object oDoor2 = GetObjectByTag("slem68dor02");
    object oDoor3 = GetObjectByTag("slem68dor03");
    object oDoor5 = GetObjectByTag("slem68dor05");
     object oDoor6 = GetObjectByTag("slem68dor06");
    
    AssignCommand(oDoor1,ActionOpenDoor(oDoor1));
    AssignCommand(oDoor2,ActionOpenDoor(oDoor2));
    AssignCommand(oDoor3,ActionOpenDoor(oDoor3));
    AssignCommand(oDoor5,ActionOpenDoor(oDoor5));
    AssignCommand(oDoor6,ActionOpenDoor(oDoor6));
}

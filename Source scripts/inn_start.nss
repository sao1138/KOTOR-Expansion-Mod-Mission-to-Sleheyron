void main()
{
   
       
    
    
    
    
     object oDoor = GetObjectByTag("slemdoorlg");
    SetLocked(oDoor,FALSE);
    DelayCommand(0.0, AssignCommand(oDoor,ActionOpenDoor(oDoor)));

    
   

    }

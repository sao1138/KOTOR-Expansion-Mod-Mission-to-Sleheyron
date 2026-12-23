void main()
{
   
       
    
    
    
    
     object oDoor = GetObjectByTag("baddoor");
    SetLocked(oDoor,FALSE);
    DelayCommand(0.1, AssignCommand(oDoor,ActionOpenDoor(oDoor)));

    
   

    }

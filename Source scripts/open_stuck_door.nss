void main()
{
   
       
    
    
    
    
     object oDoor = GetObjectByTag("Slem21Dor04");
    SetLocked(oDoor,FALSE);
    DelayCommand(2.0, AssignCommand(oDoor,ActionOpenDoor(oDoor)));

    
   

    }

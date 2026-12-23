void main()
{
   
       
     object oPC = GetFirstPC(); 
    
   object oGoodbye;
oGoodbye = GetObjectByTag("fresh_egg");
DelayCommand(1.0, DestroyObject(oGoodbye));
string sItemResRef = "pearl_2"; // Replace with the ResRef of the item

    CreateItemOnObject(sItemResRef, oPC, 1);
    
    
     
    }

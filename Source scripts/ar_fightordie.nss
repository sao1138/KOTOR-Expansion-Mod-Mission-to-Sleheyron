int StartingConditional()

{






if

( (GetIsObjectValid(GetObjectByTag("ar_grenades") ) == TRUE)||

(GetIsObjectValid(GetObjectByTag("ar_replica") )== TRUE)||

(GetIsObjectValid(GetObjectByTag("ar_zakkeg") )== TRUE)||

(GetIsObjectValid(GetObjectByTag("ar_priestess") )== TRUE)||

(GetIsObjectValid(GetObjectByTag("ar_echani") )== TRUE)||

(GetIsObjectValid(GetObjectByTag("ar_marauder"))== TRUE) ||

(GetIsObjectValid(GetObjectByTag("ar_jugg"))== TRUE) ||

(GetIsObjectValid(GetObjectByTag("ar_bantha") )== TRUE)||

(GetIsObjectValid(GetObjectByTag("ar_rancor"))== TRUE) ||

(GetIsObjectValid(GetObjectByTag("ar_czprobe") )== TRUE)||

(GetIsObjectValid(GetObjectByTag("ar_thermal") )== TRUE)||

(GetIsObjectValid(GetObjectByTag("ar_gg") )== TRUE)||

(GetIsObjectValid(GetObjectByTag("ar_alchem"))== TRUE)||
    
    (GetIsObjectValid(GetObjectByTag("ar_krayt"))== TRUE) ||
    
        (GetIsObjectValid(GetObjectByTag("ar_rakghoul"))== TRUE)||
    
            (GetIsObjectValid(GetObjectByTag("ar_assembled"))== TRUE)
    
    
    

)

{

return TRUE;

}



return FALSE;

}
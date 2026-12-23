

void main()
{
    object oWeapon = GetItemInSlot(INVENTORY_SLOT_RIGHTWEAPON, OBJECT_SELF);
    
   if ( !GetIsObjectValid(oWeapon) )
    {
        ActionEquipMostDamagingRanged(OBJECT_SELF) ;
        
        }
}

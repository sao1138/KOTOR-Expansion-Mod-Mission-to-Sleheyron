void main() {
	object object1 = GetItemPossessedBy(GetFirstPC(), "pearl_1");
    object object2 = GetItemPossessedBy(GetFirstPC(), "pearl_2");
    object object3 = GetItemPossessedBy(GetFirstPC(), "pearl_3");
    object object4 = GetItemPossessedBy(GetFirstPC(), "pearl_4");
    object object5 = GetItemPossessedBy(GetFirstPC(), "pearl_5");
    
    object oPC = GetFirstPC();
    string sItemResRef = "u_l_colo_77"; // Replace with the ResRef of the item
    
    
    
    
		DestroyObject(object1, 0.0, 0, 0.0);
    DestroyObject(object2, 0.0, 0, 0.0);
    DestroyObject(object3, 0.0, 0, 0.0);
    DestroyObject(object4, 0.0, 0, 0.0);
    DestroyObject(object5, 0.0, 0, 0.0);
     CreateItemOnObject(sItemResRef, oPC, 1);
    
	
}

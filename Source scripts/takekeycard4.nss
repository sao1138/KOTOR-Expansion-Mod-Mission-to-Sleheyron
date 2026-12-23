void main() {
    object oItem = GetItemPossessedBy(GetFirstPC(), "dinterface05");
    if (GetIsObjectValid(oItem)) {
        DestroyObject(oItem, 0.0, 0, 0.0);
    }
}
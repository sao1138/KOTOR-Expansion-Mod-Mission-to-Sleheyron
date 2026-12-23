void main()
{
    object oPC = GetFirstPC();
    object oVima = GetObjectByTag("p_vimasunrider");
    object oTerm = GetObjectByTag("iri_terminal");
    if (GetIsObjectValid(oPC) && GetIsObjectValid(oVima) && GetIsObjectValid(oTerm))
    {
        vector vPC = GetPosition(oPC);
        vector vTerm = GetPosition(oTerm);
        vector vDir = vTerm - vPC;
        vector vDest = Vector(vPC.x - vDir.y * 0.7, vPC.y + vDir.x * 0.7, vPC.z);
        if (VectorMagnitude(vDir) < 0.5)
        {
            vDest = Vector(vPC.x + 1.2, vPC.y + 1.2, vPC.z);
        }
        float fFacing = VectorToAngle(vTerm - vDest);
        AssignCommand(oVima, ClearAllActions());
        AssignCommand(oVima, ActionJumpToLocation(Location(vDest, fFacing)));
    }
}

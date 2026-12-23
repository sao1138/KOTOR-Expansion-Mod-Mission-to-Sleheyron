void main()
{
    // Get the NPC object (replace with your NPC's tag)
    object oNPC = GetObjectByTag("forcay");

    // Get the waypoint object (replace with your waypoint's tag)
    object oWaypoint = GetObjectByTag("cantina_ent");

    // Set the NPC's destination
    AssignCommand(oNPC, ActionMoveToObject(oWaypoint, FALSE)); // FALSE for walk, TRUE for run

    // Delay and then destroy the NPC
    DelayCommand(10.0f, DestroyObject(oNPC)); //Increased delay to allow for movement
}
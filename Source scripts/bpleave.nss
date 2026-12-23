void main()
{
    // Get the NPC object (replace with your NPC's tag)
    object oNPC = GetObjectByTag("Arenaenforcer3");

    // Get the waypoint object (replace with your waypoint's tag)
    object oWaypoint = GetObjectByTag("WP1");

    // Set the NPC's destination
    //AssignCommand(oNPC, ActionMoveToObject(oWaypoint, TRUE)); // FALSE for walk, TRUE for run

    // Delay and then destroy the NPC
    DelayCommand(2.0f, DestroyObject(oNPC)); //Increased delay to allow for movement
}
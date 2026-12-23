void main()
{
    // Get the NPC object (replace with your NPC's tag)
    object oNPC = GetObjectByTag("g_elite_gizka01");

    // Get the waypoint object (replace with your waypoint's tag)
    object oWaypoint = GetObjectByTag("hopspot");

    // Set the NPC's destination
    AssignCommand(oNPC, ActionMoveToObject(oWaypoint, FALSE)); // FALSE for walk, TRUE for run

   
}
void main()
{
    object oPC = GetFirstPC();

    // Get the waypoint object (replace with your waypoint's tag)
    object oWaypoint = GetObjectByTag("slemf_walk");

    // Set the PC's destination
    AssignCommand(oPC, ActionMoveToObject(oWaypoint, FALSE)); // FALSE for walk, TRUE for run

 
}
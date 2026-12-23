void PatrolToWP2(); // Forward declaration of patrol function.
void PatrolToWP1(); // Forward declaration of patrol function.

void main()
{
    // 1. Get the waypoint objects using their tags.
    object oWP1 = GetObjectByTag("droidwalk7");
    object oWP2 = GetObjectByTag("droidwalk8");
    object oNPC = OBJECT_SELF; // Get the NPC running this script.

    // 2. (No validity check in this simple version) - Assumes waypoints exist.

    // 3. Start the patrol loop by initially moving to Waypoint 1.
    PatrolToWP1(); // Call the function to start the patrol sequence.
}

// Function to move to Waypoint 1 and then initiate movement to WP2.
void PatrolToWP1()
{
    object oWP1 = GetObjectByTag("droidwalk1");
    ActionDoCommand(ActionMoveToObject(oWP1, FALSE));

    DelayCommand(5.0, // Wait at WP1, then call PatrolToWP2 to move to the next waypoint.
                 PatrolToWP2()
                );
}

// Function to move to Waypoint 2 and then initiate movement back to WP1.
void PatrolToWP2()
{
    object oWP2 = GetObjectByTag("droidwalk2");
    ActionDoCommand(ActionMoveToObject(oWP2, FALSE));

    DelayCommand(5.0, // Wait at WP2, then call PatrolToWP1 to move back to the previous waypoint (creating the loop).
                 PatrolToWP1()
                );
}
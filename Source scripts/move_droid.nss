void main()

{

object oPC = GetFirstPC();


object oNPC = GetObjectByTag("slemf_assault");



// Get the waypoint object (replace with your waypoint's tag)

object oWaypoint = GetObjectByTag("slemf2_walk");



// Set the PC's destination

DelayCommand(1.0, ChangeFactionByFaction(STANDARD_FACTION_NEUTRAL, STANDARD_FACTION_FRIENDLY_1));





DelayCommand(30.0f,ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectDeath(), oNPC));


if (GetIsObjectValid(oNPC)) (AssignCommand(oNPC, ActionMoveToObject(oWaypoint, FALSE, 0.0f)) ); // FALSE for walk, TRUE for run
if (!GetIsDead(oNPC)) (AssignCommand(oNPC, ActionMoveToObject(oWaypoint, TRUE, 0.0f)) );
    if (GetIsTrapped(oNPC)) (AssignCommand(oNPC, ActionMoveToObject(oWaypoint, TRUE, 0.0f)) );
    if (GetIsInCombat(oNPC)) (AssignCommand(oNPC, ActionMoveToObject(oWaypoint, TRUE, 0.0f)) );
    if (GetIsDebilitated(oNPC)) (AssignCommand(oNPC, ActionMoveToObject(oWaypoint, TRUE, 0.0f)) );
    if (GetIdentified(oNPC)) (AssignCommand(oNPC, ActionMoveToObject(oWaypoint, TRUE, 0.0f)) );

} 
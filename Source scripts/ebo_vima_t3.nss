#include "k_inc_utility"

void main()
{
    // Only before the Vima/T3 Ebon Hawk conversation (E[15] sets vima = 5)
    if (GetJournalEntry("vima") >= 5)
        return;

    object oPC = GetFirstPC();
    if (!GetIsObjectValid(oPC))
        return;

    object oVima = GetObjectByTag("p_vimasunrider");
    if (!GetIsObjectValid(oVima))
        return;

    vector vPos = GetPosition(oPC);
    if (vPos.x < 42.0 || vPos.x > 54.0 || vPos.y < 40.0 || vPos.y > 62.0)
        return;

    AssignCommand(oPC, ClearAllActions());
    AssignCommand(oVima, ClearAllActions());
    AssignCommand(oVima, ActionStartConversation(oPC, "party_vima", FALSE, CONVERSATION_TYPE_CINEMATIC, TRUE));
}

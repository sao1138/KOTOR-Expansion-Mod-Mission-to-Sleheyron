#include "k_inc_force"

void main()
{
    location lDeath = GetLocation(OBJECT_SELF);
    int nDC = 15;
    int nBaseDamage = 60;
    
    // Visual effect for the explosion centered on the dying NPC
    ApplyEffectAtLocation(DURATION_TYPE_INSTANT, EffectVisualEffect(1044), lDeath);
    effect ePush = EffectForcePushTargeted(lDeath);

    object oTarget = GetFirstObjectInShape(SHAPE_SPHERE, 6.0, lDeath);
    while(GetIsObjectValid(oTarget))
    {
        if(!GetIsNeutral(oTarget))
        {
            // ReflexSave returns 1 on success, 0 on failure
            // Damage is divided by 1 on failure, and by 2 on success
            int nSaved = ReflexSave(oTarget, nDC, SAVING_THROW_TYPE_BLASTER);
            int nFinalDamage = nBaseDamage / (nSaved + 1);

            ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectDamage(nFinalDamage, DAMAGE_TYPE_BLASTER), oTarget);
            ApplyEffectToObject(DURATION_TYPE_TEMPORARY, ePush, oTarget, 0.1);
        }
        oTarget = GetNextObjectInShape(SHAPE_SPHERE, 6.0, lDeath);
    }
}
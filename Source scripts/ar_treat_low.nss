



int StartingConditional()
{
    int nCompareAmt = 10 ;
    if( GetSkillRank( SKILL_TREAT_INJURY, GetPCSpeaker() ) > nCompareAmt ) {
        return TRUE;
    }
    return FALSE;
}
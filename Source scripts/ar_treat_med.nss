



int StartingConditional()
{
    int nCompareAmt =  14 ;
    if( GetSkillRank( SKILL_TREAT_INJURY, GetPCSpeaker() ) > nCompareAmt ) {
        return TRUE;
    }
    return FALSE;
}
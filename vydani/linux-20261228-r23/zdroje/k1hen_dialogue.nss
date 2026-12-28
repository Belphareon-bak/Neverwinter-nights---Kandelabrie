#include "k1hen_inc"

void RestoreHold(object hen)
{
    if (GetLocalInt(hen, "k1hen_hold")) SetCommandable(FALSE, hen);
}

void main()
{
    object hen = OBJECT_SELF;
    if (!GetIsObjectValid(GetMaster(hen)) && GetLocalInt(hen,"hench_rent")>0)
    {
        object owner=GetLastSpeaker();
        if (GetListenPatternNumber()==-1 && K1HenOwner(owner) && K1HenAvailable(owner) &&
            GetLocalObject(GetModule(),K1HenLiveKey(owner))==hen &&
            GetLocalString(hen,K1_HEN_OWNER)==GetCharacterGUID(owner) && !GetIsDead(hen))
        {
            if (!K1HenCanJoin(owner)) SendMessageToPC(owner,"Nejdøív uvolni místo v družinì.");
            else
            {
                SetLocalInt(owner,K1_HEN_PENDING,TRUE);
                K1HenRestore(owner);
            }
        }
        return;
    }
    if (!GetLocalInt(hen, "k1hen_hold"))
    {
        string previous = GetLocalString(hen, "k1hen_prev_dialogue");
        if (previous != "") ExecuteScript(previous, hen);
        return;
    }

    object pc = GetLastSpeaker();
    if (GetListenPatternNumber() != -1 || !K1HenOwner(pc) || K1HenActive(pc) != hen) return;

    // The engine requires a commandable speaker to start a conversation.
    SetCommandable(TRUE, hen);
    BeginConversation("k1hen_debt", pc);
    DelayCommand(0.5, RestoreHold(hen));
}

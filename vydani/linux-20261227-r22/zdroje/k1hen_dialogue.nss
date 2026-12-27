#include "k1hen_inc"

void RestoreHold(object hen)
{
    if (GetLocalInt(hen, "k1hen_hold")) SetCommandable(FALSE, hen);
}

void main()
{
    object hen = OBJECT_SELF;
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

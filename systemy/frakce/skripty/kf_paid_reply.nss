#include "kf_paid_dlg_inc"

void main()
{
    object pc = GetPCSpeaker();
    string order = GetScriptParam("order");
    // Povel mění frontu akcí až po uzavření rozhovoru enginem.
    DelayCommand(0.1, KfPaidOrder(pc, OBJECT_SELF, order));
}

#include "kf_paid_dlg_inc"

int StartingConditional()
{
    return KfPaidCanOrder(GetPCSpeaker(), OBJECT_SELF, GetScriptParam("order"));
}

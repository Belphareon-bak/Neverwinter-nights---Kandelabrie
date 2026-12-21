#include "hvd_ioun"
#include "hvd_shape_seal"

void main()
{
    if (GetLastRestEventType() != REST_EVENTTYPE_REST_FINISHED) return;
    object player = GetLastPCRested();
    HVD_IounRest(player);
    HVD_ResetShapeSeal(player);
}

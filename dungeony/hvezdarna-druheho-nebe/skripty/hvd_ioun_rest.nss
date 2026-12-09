#include "hvd_ioun"

void main()
{
    if (GetLastRestEventType() == REST_EVENTTYPE_REST_FINISHED) HVD_IounRest(GetLastPCRested());
}

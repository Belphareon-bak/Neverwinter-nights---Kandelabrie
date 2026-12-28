#include "wb8_city_inc"
#include "k23_visit_i"

void main()
{
    if (GetIsPC(GetExitingObject()) && K23Mountain(GetTag(OBJECT_SELF)))
        AssignCommand(GetModule(),DelayCommand(0.1,K23Poll()));
    if (GetTag(OBJECT_SELF)=="wbmi_mesto") WBCityLeave(GetExitingObject());
}

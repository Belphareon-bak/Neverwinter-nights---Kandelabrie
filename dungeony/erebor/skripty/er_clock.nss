#include "er_core"

void main()
{
    ERStep(0);
    ERStep(1);
    DelayCommand(.30,ExecuteScript("er_clock",OBJECT_SELF));
}

#include "k23_ai_i"
void main()
{
    if (!Think23(TRUE))
        ExecuteScript(GetLocalString(OBJECT_SELF,"k23_old_heart"),OBJECT_SELF);
}

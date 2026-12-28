#include "k23_ai_i"
void main()
{
    if (!Think23(FALSE))
        ExecuteScript(GetLocalString(OBJECT_SELF,"k23_old_notice"),OBJECT_SELF);
}

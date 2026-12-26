////////////////////////////////////////////////////////////////
// Script Name : Henchmen System - Merchant Script
// Author      : Juraj H. (Mustafa)
// Created on  : 19.8.2007 ; Revisions : 20.8.2007 (JH)
// Description : This is just a helping script to assume which type of henchman
//               was chosen and store the value on the merchant
////////////////////////////////////////////////////////////////
void main()
{
    object pc = GetPCSpeaker();
    if (!GetIsPC(pc)) return;
    string family = GetStringLeft(GetLocalString(OBJECT_SELF, "hench_select"), 13);
    SetLocalString(pc, "k1hen_quote", family + "04");
}

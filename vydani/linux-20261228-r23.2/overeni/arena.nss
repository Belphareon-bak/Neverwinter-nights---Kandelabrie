string I(int x){return IntToString(x);}
void go(object a,object h){AssignCommand(a,ActionAttack(h));}
void arena(int i){
 int g=i%5;
 string n="ats_c_j109_e_oyx";
 if(g==0)n="ats_c_j109_e_amy";
 if(g==1)n="qa4";
 if(g==2)n="qa8";
 if(g==4)n="ats_c_j121_e_oyx";
 object area=CreateArea("kandelabrie","QA"+I(i));
 object h=CreateObject(OBJECT_TYPE_CREATURE,"k1tav_f30",Location(area,Vector(12.0,5.0,0.0),0.0));
 SetAILevel(h,4);SetImmortal(h,TRUE);
 ChangeToStandardFaction(h,STANDARD_FACTION_DEFENDER);
 SetStandardFactionReputation(STANDARD_FACTION_HOSTILE,0,h);
 SetLocalString(h,"group",n);
 object am=CreateItemOnObject(n,h);
 AssignCommand(h,ActionEquipItem(am,INVENTORY_SLOT_NECK));
 DelayCommand(3.0,PrintString("QA23|"+n+" ac="+I(GetAC(h))+" worn="+GetResRef(GetItemInSlot(INVENTORY_SLOT_NECK,h))));
 int j;
 for(j=0;j<5;j++){
 float d=IntToFloat(j)*72.0;
 object a=CreateObject(OBJECT_TYPE_CREATURE,"k1tav_f05",Location(area,Vector(12.0+1.6*cos(d),5.0+1.6*sin(d),0.0),d+180.0));
 SetAILevel(a,4);SetImmortal(a,TRUE);
 ChangeToStandardFaction(a,STANDARD_FACTION_HOSTILE);
 SetStandardFactionReputation(STANDARD_FACTION_DEFENDER,0,a);
 object w=CreateItemOnObject("k1hg_f00",a);
 AssignCommand(a,ActionEquipItem(w,INVENTORY_SLOT_RIGHTHAND));
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,EffectHaste(),a);
 DelayCommand(4.0,go(a,h));
 }
}
void report(){
 int i;
 for(i=0;i<5;i++){
 string n=GetLocalString(GetModule(),"g"+I(i));
 }
 PrintString("QA23|DONE");
}
void main(){
 int i;for(i=0;i<40;i++)DelayCommand(0.1*IntToFloat(i),arena(i));
 DelayCommand(55.0,report());
}

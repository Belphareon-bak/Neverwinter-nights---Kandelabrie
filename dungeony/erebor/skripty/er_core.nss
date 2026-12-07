// Výtahy používají index 0 až 7 od P-5 k P+2.
string ERId(int value) { return IntToString(value); }
string ERKey(int lift) { if (lift==0) return "a"; return "b"; }
string ERName(int lift) { if (lift==0) return "VA"; return "VB"; }

string ERFloor(int stop)
{
    int number=stop-5;
    if (number>0) return "P+"+ERId(number);
    return "P"+ERId(number);
}

int ERGet(string key,int lift)
{
    return GetLocalInt(GetModule(),"er_"+key+"_"+ERKey(lift));
}

void ERSet(string key,int lift,int value)
{
    SetLocalInt(GetModule(),"er_"+key+"_"+ERKey(lift),value);
}

object ERAt(string kind,int lift,int floor)
{
    return GetObjectByTag("er_"+kind+"_"+ERKey(lift)+ERId(floor));
}

object ERCabin(int lift)
{
    return GetObjectByTag("er_cabin_"+ERKey(lift));
}

int ERPowered(int lift)
{
    return GetLocalInt(GetModule(),"er_cistern") && ERGet("valve",lift);
}

int ERNear(object a,object b,float reach)
{
    return GetIsObjectValid(a) && GetIsObjectValid(b) && GetArea(a)==GetArea(b) && GetDistanceBetween(a,b)<=reach;
}

void ERMove(object pc,object target)
{
    if (!GetIsPC(pc) || GetIsDead(pc) || !GetIsObjectValid(target)) return;
    AssignCommand(pc,ClearAllActions(TRUE));
    AssignCommand(pc,JumpToLocation(GetLocation(target)));
}

void ERRiders(int lift,string message)
{
    object pc;
    for (pc=GetFirstPC();GetIsObjectValid(pc);pc=GetNextPC())
        if (GetArea(pc)==GetArea(ERCabin(lift))) SendMessageToPC(pc,message);
}

void ERPanel(int lift)
{
    string label="připravená v "+ERFloor(ERGet("current",lift));
    if (ERGet("remaining",lift)>0) label="na cestě do "+ERFloor(ERGet("target",lift));
    if (ERGet("brake",lift)) label="zabrzděná · "+label;
    if (!ERPowered(lift) && !ERGet("brake",lift)) label+=" · odstavený pohon";
    int i;
    for (i=0;i<8;i++)
    {
        SetName(ERAt("bell",lift,i),ERName(lift)+" · "+label);
        object gate=ERAt("grille",lift,i);
        float height=0.;
        if (!ERGet("remaining",lift) && i==ERGet("current",lift)) height=4.2;
        SetObjectVisualTransform(gate,OBJECT_VISUAL_TRANSFORM_TRANSLATE_Z,height,1,1.1);
    }
    SetName(GetObjectByTag("er_panel_"+ERKey(lift)),ERName(lift)+" · "+label);
}

void ERDock(int lift,int floor)
{
    object module=GetModule();
    string key="er_visible_"+ERKey(lift);
    object old=GetLocalObject(module,key);
    if (GetIsObjectValid(old)) DestroyObject(old);
    object marker=ERAt("cage",lift,floor);
    object part=CreateObject(OBJECT_TYPE_PLACEABLE,"er_"+ERKey(lift)+"_cage",GetLocation(marker));
    SetLocalObject(module,key,part);
    ERSet("current",lift,floor);
    ERSet("remaining",lift,0);
    ERSet("brake",lift,0);
    ERPanel(lift);
}

void ERFlow(int lift)
{
    string key=ERKey(lift);
    object wheel=GetObjectByTag("er_wheel_"+key);
    object waves=GetObjectByTag("er_water_"+key);
    int supply=GetLocalInt(GetModule(),"er_cistern");
    int wet=ERPowered(lift);
    float streamHeight=-30.;
    float bypassHeight=-30.;
    if (wet) streamHeight=0.;
    if (supply && !wet) bypassHeight=0.;
    int section;
    for (section=0;section<3;section++)
    {
        SetObjectVisualTransform(GetObjectByTag("er_stream_"+key+ERId(section)),
                                 OBJECT_VISUAL_TRANSFORM_TRANSLATE_Z,streamHeight);
        SetObjectVisualTransform(GetObjectByTag("er_bypass_"+key+ERId(section)),
                                 OBJECT_VISUAL_TRANSFORM_TRANSLATE_Z,bypassHeight);
    }
    SetObjectVisualTransform(wheel,OBJECT_VISUAL_TRANSFORM_ROTATE_Y,0.);
    if (wet)
    {
        SetObjectVisualTransform(wheel,OBJECT_VISUAL_TRANSFORM_ROTATE_Y,360.0,1,6.0,TRUE,0,0,-1);
        SoundObjectPlay(waves);
    }
    else SoundObjectStop(waves);
    string valve=" · obtok";
    if (ERGet("valve",lift)) valve=" · voda na kolo";
    SetName(GetObjectByTag("er_valve_"+key),"Stavidlo "+ERName(lift)+valve);
    ERPanel(lift);
}

int ERBegin(int lift,int target)
{
    int current=ERGet("current",lift);
    if (!ERPowered(lift) || ERGet("remaining",lift)>0 || target==current || target<0 || target>7)
        return FALSE;
    ERSet("target",lift,target);
    ERSet("remaining",lift,4+abs(target-current)*3);
    ERSet("brake",lift,0);
    object cage=GetLocalObject(GetModule(),"er_visible_"+ERKey(lift));
    float offset=-11.;
    if (target>current) offset=10.5;
    SetObjectVisualTransform(cage,OBJECT_VISUAL_TRANSFORM_TRANSLATE_Z,offset,1,2.1);
    ERPanel(lift);
    ERRiders(lift,ERName(lift)+" · naviják zabral. Směr "+ERFloor(target)+".");
    PrintString("EREBOR|DEPART|"+ERName(lift)+"|"+ERFloor(current)+"|"+ERFloor(target));
    return TRUE;
}

void ERStep(int lift)
{
    int pending=ERGet("remaining",lift);
    if (pending<=0) return;
    if (!ERPowered(lift) && !ERGet("manual",lift))
    {
        if (ERGet("brake",lift)) return;
        ERSet("brake",lift,1);
        ERPanel(lift);
        ERRiders(lift,"Pohon se zastavil. Brzda drží klec. Na ovladači je nouzové srovnání.");
        PrintString("EREBOR|BRAKE|"+ERName(lift));
        return;
    }
    if (ERGet("brake",lift))
    {
        ERSet("brake",lift,0);
        ERPanel(lift);
        ERRiders(lift,"Brzda povolila a klec pokračuje.");
    }
    if (pending>1)
    {
        ERSet("remaining",lift,pending-1);
        return;
    }
    int floor=ERGet("target",lift);
    ERSet("manual",lift,0);
    ERDock(lift,floor);
    ERRiders(lift,ERName(lift)+" · přistaveno v "+ERFloor(floor)+". Použij výstup na podestu.");
    PrintString("EREBOR|ARRIVE|"+ERName(lift)+"|"+ERFloor(floor));
}

void ERManual(object pc,int lift)
{
    if (GetArea(pc)!=GetArea(ERCabin(lift)) || ERPowered(lift) || !ERGet("brake",lift)) return;
    ERSet("target",lift,ERGet("current",lift));
    ERSet("manual",lift,1);
    ERSet("remaining",lift,5);
    ERRiders(lift,"Ruční převod srovná klec s poslední podestou.");
}

void ERChoose(object pc,int target)
{
    int lift=GetLocalInt(pc,"er_lift_choice");
    if (!GetIsPC(pc) || GetIsDead(pc) || GetArea(pc)!=GetArea(ERCabin(lift))) return;
    if (ERBegin(lift,target)) return;
    if (ERGet("remaining",lift)) SendMessageToPC(pc,"Klec je právě na cestě.");
    else if (!ERPowered(lift)) SendMessageToPC(pc,"Stavidlo je mimo pohon. K dispozici je výstup na podestu.");
    else SendMessageToPC(pc,"Klec už stojí v "+ERFloor(target)+".");
}

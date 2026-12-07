// Výtahy používají index 0 až 7 od P-5 k P+2.
#include "er_measure"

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

float ERRideHeight(int lift)
{
    return GetLocalFloat(GetModule(),"er_height_"+ERKey(lift));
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

int ERCanBoard(int lift,int floor)
{
    return !ERGet("remaining",lift) && ERGet("current",lift)==floor;
}

void ERBoard(object pc,int lift,int floor,string method)
{
    if (!GetIsPC(pc) || GetIsDead(pc) || !ERCanBoard(lift,floor) ||
        GetArea(pc)!=GetArea(ERAt("landing",lift,floor))) return;
    ERMove(pc,ERCabin(lift));
    PrintString("EREBOR|BOARD|"+ERName(lift)+"|"+ERFloor(floor)+"|"+method);
}

int ERAtBoardingThreshold(object pc,object threshold)
{
    if (!GetIsObjectValid(threshold) || GetArea(pc)!=GetArea(threshold)) return FALSE;
    vector feet=GetPosition(pc);
    vector center=GetPosition(threshold);
    return fabs(feet.z-center.z)<1.5 &&
           feet.x>=GetLocalFloat(threshold,"x0") && feet.x<=GetLocalFloat(threshold,"x1") &&
           feet.y>=GetLocalFloat(threshold,"y0") && feet.y<=GetLocalFloat(threshold,"y1");
}

void ERBoardThrough(object pc,object threshold,int tries)
{
    if (!GetIsPC(pc) || GetIsDead(pc) || !ERAtBoardingThreshold(pc,threshold)) return;
    int lift=GetLocalInt(threshold,"er_lift");
    int floor=GetLocalInt(threshold,"er_floor");
    if (!ERCanBoard(lift,floor)) return;
    ERBoard(pc,lift,floor,"walk");
    if (tries>1) DelayCommand(.26,ERBoardThrough(pc,threshold,tries-1));
}

void ERBoardWaiters(int lift,int floor)
{
    if (!ERCanBoard(lift,floor)) return;
    object threshold=ERAt("board",lift,floor);
    object pc=GetFirstPC();
    while (GetIsObjectValid(pc))
    {
        object next=GetNextPC();
        ERBoardThrough(pc,threshold,2);
        pc=next;
    }
}

void ERRiders(int lift,string message)
{
    object pc;
    for (pc=GetFirstPC();GetIsObjectValid(pc);pc=GetNextPC())
        if (GetArea(pc)==GetArea(ERCabin(lift))) SendMessageToPC(pc,message);
}

int EROccupied(int lift)
{
    object cabin=GetArea(ERCabin(lift));
    object pc;
    for (pc=GetFirstPC();GetIsObjectValid(pc);pc=GetNextPC())
        if (GetArea(pc)==cabin && !GetIsDead(pc)) return TRUE;
    return FALSE;
}

void ERLookAlongShaft(int lift)
{
    object cabin=GetArea(ERCabin(lift));
    object pc;
    for (pc=GetFirstPC();GetIsObjectValid(pc);pc=GetNextPC())
        if (GetArea(pc)==cabin && !GetIsDead(pc))
            AssignCommand(pc,SetCameraFacing(90.,10.4,52.,CAMERA_TRANSITION_TYPE_FAST));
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

void ERVertical(object objectToMove,float offset,float seconds=0.,int easing=OBJECT_VISUAL_TRANSFORM_LERP_LINEAR)
{
    if (!GetIsObjectValid(objectToMove)) return;
    if (seconds>0.)
        SetObjectVisualTransform(objectToMove,OBJECT_VISUAL_TRANSFORM_TRANSLATE_Z,offset,easing,seconds);
    else SetObjectVisualTransform(objectToMove,OBJECT_VISUAL_TRANSFORM_TRANSLATE_Z,offset);
}

object ERSpawnCage(int lift,int floor)
{
    return CreateObject(OBJECT_TYPE_PLACEABLE,"er_"+ERKey(lift)+"_cage",GetLocation(ERAt("cage",lift,floor)));
}

void ERInsideGate(int lift,int open,float seconds)
{
    float position=0.;
    if (open) position=3.48;
    ERVertical(GetObjectByTag("er_cgate_"+ERKey(lift)),position,seconds,OBJECT_VISUAL_TRANSFORM_LERP_SMOOTHSTEP);
}

void ERClearApproach(int lift)
{
    string key="er_arriving_"+ERKey(lift);
    object part=GetLocalObject(GetModule(),key);
    if (GetIsObjectValid(part)) DestroyObject(part);
    DeleteLocalObject(GetModule(),key);
}

void ERDock(int lift,int floor)
{
    object module=GetModule();
    string key="er_visible_"+ERKey(lift);
    object old=GetLocalObject(module,key);
    string incomingKey="er_arriving_"+ERKey(lift);
    object part=GetLocalObject(module,incomingKey);
    DeleteLocalObject(module,incomingKey);
    if (GetIsObjectValid(part) && !ERNear(part,ERAt("cage",lift,floor),.2))
    {
        DestroyObject(part);
        part=OBJECT_INVALID;
    }
    if (!GetIsObjectValid(part))
    {
        if (ERNear(old,ERAt("cage",lift,floor),.2)) part=old;
        else part=ERSpawnCage(lift,floor);
    }
    if (GetIsObjectValid(old) && old!=part) DestroyObject(old);
    SetLocalObject(module,key,part);
    ERVertical(part,0.);
    SetLocalFloat(module,"er_height_"+ERKey(lift),ERDeck(floor));
    ERVertical(GetObjectByTag("er_shaft_"+ERKey(lift)),-ERDeck(floor));
    ERInsideGate(lift,TRUE,0.);
    ERSet("current",lift,floor);
    ERSet("remaining",lift,0);
    ERSet("brake",lift,0);
    ERSet("manual",lift,0);
    ERSet("unload",lift,0);
    SoundObjectStop(GetObjectByTag("er_drive_"+ERKey(lift)));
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

void ERTrip(int lift,int target,int steps,int unload,int manual)
{
    SetLocalFloat(GetModule(),"er_origin_"+ERKey(lift),ERRideHeight(lift));
    ERClearApproach(lift);
    ERSet("target",lift,target);
    ERSet("steps",lift,steps);
    ERSet("remaining",lift,steps+7);
    ERSet("brake",lift,0);
    ERSet("manual",lift,manual);
    ERSet("unload",lift,unload);
    ERInsideGate(lift,FALSE,.69);
    ERPanel(lift);
    if (unload) ERLookAlongShaft(lift);
}

int ERBegin(int lift,int target,int unload=FALSE)
{
    int current=ERGet("current",lift);
    if (!ERPowered(lift) || ERGet("remaining",lift)>0 || target==current || target<0 || target>7)
        return FALSE;
    ERTrip(lift,target,5+abs(target-current)*4,unload,FALSE);
    ERRiders(lift,ERName(lift)+" · mříž se zavírá. Cíl "+ERFloor(target)+".");
    PrintString("EREBOR|DEPART|"+ERName(lift)+"|"+ERFloor(current)+"|"+ERFloor(target));
    return TRUE;
}

void ERRideFrame(int lift,float height)
{
    object module=GetModule();
    string key=ERKey(lift);
    float last=ERRideHeight(lift);
    SetLocalFloat(module,"er_height_"+key,height);
    ERVertical(GetObjectByTag("er_shaft_"+key),-height,.30);
    int current=ERGet("current",lift);
    int target=ERGet("target",lift);
    string sourceKey="er_visible_"+key;
    object source=GetLocalObject(module,sourceKey);
    if (GetIsObjectValid(source))
    {
        float shift=height-ERDeck(current);
        ERVertical(source,shift,.30);
        if (fabs(shift)>9.7)
        {
            DestroyObject(source,.32);
            DeleteLocalObject(module,sourceKey);
            source=OBJECT_INVALID;
        }
    }
    float offset=height-ERDeck(target);
    if ((target!=current || !GetIsObjectValid(source)) && fabs(offset)<=9.7)
    {
        string destKey="er_arriving_"+key;
        object approaching=GetLocalObject(module,destKey);
        if (!GetIsObjectValid(approaching))
        {
            approaching=ERSpawnCage(lift,target);
            SetLocalObject(module,destKey,approaching);
            ERVertical(approaching,last-ERDeck(target));
        }
        ERVertical(approaching,offset,.30);
    }
}

void ERUnload(int lift,int floor)
{
    object room=GetArea(ERCabin(lift));
    object landing=ERAt("landing",lift,floor);
    object pc=GetFirstPC();
    while (GetIsObjectValid(pc))
    {
        object next=GetNextPC();
        if (GetArea(pc)==room && !GetIsDead(pc))
        {
            ERMove(pc,landing);
            PrintString("EREBOR|EXIT|"+ERName(lift)+"|"+ERFloor(floor)+"|auto");
        }
        pc=next;
    }
}

void ERStep(int lift)
{
    int pending=ERGet("remaining",lift);
    if (pending<=0) return;
    object sound=GetObjectByTag("er_drive_"+ERKey(lift));
    int steps=ERGet("steps",lift);
    if (pending>4 && !ERPowered(lift) && !ERGet("manual",lift))
    {
        if (ERGet("brake",lift)) return;
        ERSet("brake",lift,1);
        SoundObjectStop(sound);
        ERPanel(lift);
        ERRiders(lift,"Pohon se zastavil. Brzda drží klec. Na ovladači je nouzové srovnání.");
        PrintString("EREBOR|BRAKE|"+ERName(lift));
        return;
    }
    int resume=ERGet("brake",lift);
    if (resume)
    {
        ERSet("brake",lift,0);
        ERPanel(lift);
        ERRiders(lift,"Brzda povolila a klec pokračuje.");
        PrintString("EREBOR|RESUME|"+ERName(lift));
    }
    int floor=ERGet("target",lift);
    if (pending>4 && pending<=steps+4)
    {
        if (pending==steps+4 || resume) SoundObjectPlay(sound);
        if (pending==steps+4) PrintString("EREBOR|MOTION|"+ERName(lift));
        float progress=IntToFloat(steps+5-pending)/IntToFloat(steps);
        float ramp=progress*progress*(3.-2.*progress);
        float start=GetLocalFloat(GetModule(),"er_origin_"+ERKey(lift));
        ERRideFrame(lift,start+(ERDeck(floor)-start)*ramp);
    }
    if (pending==4)
    {
        SoundObjectStop(sound);
        SoundObjectPlay(GetObjectByTag("er_clunk_"+ERKey(lift)));
        ERInsideGate(lift,TRUE,.72);
        PrintString("EREBOR|LEVEL|"+ERName(lift)+"|"+ERFloor(floor));
    }
    if (pending>1)
    {
        ERSet("remaining",lift,pending-1);
        return;
    }
    int unload=ERGet("unload",lift);
    ERDock(lift,floor);
    ERRiders(lift,ERName(lift)+" · přistaveno v "+ERFloor(floor)+".");
    PrintString("EREBOR|ARRIVE|"+ERName(lift)+"|"+ERFloor(floor));
    if (unload) ERUnload(lift,floor);
    DelayCommand(1.1,ERBoardWaiters(lift,floor));
}

void ERManual(object pc,int lift)
{
    if (GetArea(pc)!=GetArea(ERCabin(lift)) || ERPowered(lift) || !ERGet("brake",lift)) return;
    int last=ERGet("current",lift);
    int steps=5+FloatToInt(fabs(ERRideHeight(lift)-ERDeck(last))*.62);
    ERTrip(lift,last,steps,TRUE,TRUE);
    ERRiders(lift,"Ruční převod srovná klec s poslední podestou.");
}

void ERChoose(object pc,int target)
{
    int lift=GetLocalInt(pc,"er_lift_choice");
    if (!GetIsPC(pc) || GetIsDead(pc) || GetArea(pc)!=GetArea(ERCabin(lift))) return;
    if (ERBegin(lift,target,TRUE)) return;
    if (ERGet("remaining",lift)) SendMessageToPC(pc,"Klec je právě na cestě.");
    else if (!ERPowered(lift)) SendMessageToPC(pc,"Stavidlo je mimo pohon. K dispozici je výstup na podestu.");
    else SendMessageToPC(pc,"Klec už stojí v "+ERFloor(target)+".");
}

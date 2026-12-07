string ReadTag(string name)
{
    string tag="";
    int i;
    for (i=0;i<GetStringLength(name);i++)
    {
        string ch=GetSubString(name,i,1);
        if (ch=="-") ch="_";
        tag+=ch;
    }
    return tag;
}

void main()
{
    object pc=GetPCChatSpeaker();
    string message=GetPCChatMessage();
    if (GetStringLeft(message,3)!="qa " || !GetIsPC(pc)) return;
    SetPCChatMessage("");
    string command=GetSubString(message,3,GetStringLength(message)-3);
    if (command=="pos")
    {
        vector at=GetPosition(pc);
        PrintString("ERQA|POS|"+GetResRef(GetArea(pc))+"|"+
                    FloatToString(at.x,1,2)+"|"+FloatToString(at.y,1,2)+"|"+FloatToString(at.z,1,2));
    }
    if (GetStringLeft(command,4)=="use ")
    {
        object item=GetObjectByTag(ReadTag(GetSubString(command,4,GetStringLength(command)-4)));
        if (GetIsObjectValid(item) && GetArea(item)==GetArea(pc))
            AssignCommand(pc,ActionInteractObject(item));
    }
    if (GetStringLeft(command,5)=="walk ")
    {
        string position=GetSubString(command,5,GetStringLength(command)-5);
        int split=FindSubString(position," ");
        float x=StringToFloat(GetStringLeft(position,split));
        float y=StringToFloat(GetSubString(position,split+1,GetStringLength(position)-split-1));
        float z=0.;
        if (GetResRef(GetArea(pc))=="er_village" && y>=94.) z=1.68;
        if (x==72.0 && y>50. && y<62.) z=.40*(y-62.);
        if (x==80.0 && y>50. && y<62.) z=.40*(y-50.);
        AssignCommand(pc,ClearAllActions());
        AssignCommand(pc,ActionForceMoveToLocation(Location(GetArea(pc),Vector(x,y,z),90.0),TRUE,10.0));
    }
    if (GetStringLeft(command,5)=="spot ")
    {
        string position=GetSubString(command,5,GetStringLength(command)-5);
        int split=FindSubString(position," ");
        float x=StringToFloat(GetStringLeft(position,split));
        float y=StringToFloat(GetSubString(position,split+1,GetStringLength(position)-split-1));
        AssignCommand(pc,JumpToLocation(Location(GetArea(pc),Vector(x,y,0.),90.)));
    }
    if (GetStringLeft(command,6)=="frame ")
    {
        string settings=GetSubString(command,6,GetStringLength(command)-6);
        int split=FindSubString(settings," ");
        float yaw=StringToFloat(GetStringLeft(settings,split));
        settings=GetSubString(settings,split+1,GetStringLength(settings)-split-1);
        split=FindSubString(settings," ");
        float distance=StringToFloat(GetStringLeft(settings,split));
        float pitch=StringToFloat(GetSubString(settings,split+1,GetStringLength(settings)-split-1));
        AssignCommand(pc,SetCameraFacing(yaw,distance,pitch,CAMERA_TRANSITION_TYPE_FAST));
    }
    if (GetStringLeft(command,5)=="jump ")
    {
        object point=GetWaypointByTag(ReadTag(GetSubString(command,5,GetStringLength(command)-5)));
        if (GetIsObjectValid(point))
        {
            PrintString("ERQA|JUMP|"+GetTag(point));
            AssignCommand(pc,JumpToLocation(GetLocation(point)));
        }
    }
}

#include "_inc_config"
#include "_inc_db_aps"
#include "_inc_debug"

string PPIS_OBJECT_KAN_ID_CARD = "kand_id_card";
string PPIS_KAN_ID_CARD_ITEM_RESREF = "kpb_res_";

void PrepareKPBVariableQuery(string sSQL, string sGUID, string sVariableName)
{
    SQLExecDirect(sSQL);
    SqlBindString(g_last_aps_query, "@guid", sGUID);
    SqlBindString(g_last_aps_query, "@name", sVariableName);
}

void DeleteKPBVariables(string sGUID, string sVariablesName)
{
    if(sGUID == "") return;
    DebugInfo("spusten DeleteKPBVariables, sGUID =" + sGUID);
    PrepareKPBVariableQuery("DELETE FROM " + TABLE_CHARACTERS_VARIABLES
        + " WHERE GUID = @guid AND VariableName LIKE @name",
        sGUID, "%" + sVariablesName + "%");
}

void DeleteKPBVariable(string sGUID, string sVariableName)
{
    if(sGUID == "") return;
    PrepareKPBVariableQuery("DELETE FROM " + TABLE_CHARACTERS_VARIABLES
        + " WHERE GUID = @guid AND VariableName = @name", sGUID, sVariableName);
}

void StoreKPBVariable(string sGUID, string sVariableName, string sVariableValue)
{
    DebugInfo("spusten StoreKPBVariable");
    if(sGUID == "") return;
    PrepareKPBVariableQuery("INSERT INTO " + TABLE_CHARACTERS_VARIABLES
        + " (GUID,CharacterTag,VariableName,VariableValue,Expiration,CharacterName,PlayerName)"
        + " VALUES (@guid, '', @name, @value, 0, '', '')", sGUID, sVariableName);
    SqlBindString(g_last_aps_query, "@value", sVariableValue);
}

string GetKPBVariable(string sGUID, string sVariableName)
{
    PrepareKPBVariableQuery("SELECT VariableValue FROM " + TABLE_CHARACTERS_VARIABLES
        + " WHERE GUID = @guid AND CharacterTag = '' AND VariableName = @name",
        sGUID, sVariableName);
    return SQLFetch() ? SQLGetData(1) : "";
}

void RestoreKPBItems(object oPC)
{
    string sGUID = GetLocalString(oPC, "GUID");
    // neni bug, nic nedelam
    if(GetKPBVariable(sGUID, "KPB_ODLOG_BUG") != "1") return;

    string sItem;
    object oCard = GetItemPossessedBy(oPC, PPIS_OBJECT_KAN_ID_CARD);
    if(!GetIsObjectValid(oCard)) return;

    int i = 1;

    for(i = 1; i <= 50; i++){
        DeleteLocalString(oCard, PPIS_KAN_ID_CARD_ITEM_RESREF + IntToString(i));
    }

    for(i = 1; i <= 50; i++){
        sItem = GetKPBVariable(sGUID, PPIS_KAN_ID_CARD_ITEM_RESREF + IntToString(i));
        if(sItem != "")
        {
            SetLocalString(oCard, PPIS_KAN_ID_CARD_ITEM_RESREF + IntToString(i), sItem);
        }
        else break; // konec
    }

    // odmazu vse o bugu z db
    DeleteKPBVariable(sGUID, "KPB_ODLOG_BUG");
    for(i = 1; i <= 50; i++){
        DeleteKPBVariable(sGUID, PPIS_KAN_ID_CARD_ITEM_RESREF + IntToString(i));
    }
    DebugInfo("predmety v bance obnoveny po odlog bugu");
}

#include "ats_inc_leave"
//#include "_inc_db_char"
#include "_inc_globals"
#include "inc_dsystem"
#include "inc_hajek_obrad"
#include "habd_include"

void main()
{
    object oPC = GetExitingObject();
    ExecuteScript("k1hen_leave", oPC);

    // ==========================================
    // 1. ULOŽENÍ POLOHY A HP NA KARTIČKU
    // ==========================================
    if (GetIsPC(oPC) && !GetIsDM(oPC))
    {
        object oCard = GetItemPossessedBy(oPC, "kand_id_card");
        if (GetIsObjectValid(oCard))
        {
            string sAreaTag = GetTag(GetArea(oPC));
            int nIsAlive = (GetCurrentHitPoints(oPC) > 0 && sAreaTag != "ocistec") ? 1 : 0;

            SetLocalInt(oCard, "KAND_IS_ALIVE", nIsAlive);
            SetLocalInt(oCard, "KAND_SAVED_HP", GetCurrentHitPoints(oPC));
            SetLocalLocation(oCard, "KAND_SAVED_LOC", GetLocation(oPC));
        }
    }

    // Uložení stavu v databázi modulu
    SavePCStatus(oPC);

    // ATS systém
    ATS_ClientClose(oPC);

    // Spuštění skriptu Artefaktu při odchodu z modulu
    ExecuteScript("art_nebkor_mex", oPC);

    // Logout info
    CharacterLogout(oPC);

    // POZNÁMKA: ExecuteScript("_removeboosts", oPC) je zakomentovaný,
    // aby hráčům při relogu nebo pádu hry NEZMIZELY aktivní buffy!
    // ExecuteScript("_removeboosts", oPC);

    // Systém smrti... položení mrtvolek
    PlayerLeave(oPC);

    // Odpojení od družidského obřadu
    Hajek_ExitPC(oPC, OBJECT_INVALID);

    // HABD systém
    HABDSetDBOnClientLeave(GetName(GetExitingObject()));

    // ==========================================
    // 2. BEZPEČNÉ ULOŽENÍ POSTAVY DO VAULTU
    // ==========================================
    if (GetIsPC(oPC) && !GetIsDM(oPC))
    {
        // Uloží soubor postavy (.bic) do servervaultu se zachovanými buffy
        ExportSingleCharacter(oPC);
    }
}

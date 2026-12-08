#include "inc_gsystem"
#include "kf_world"

void main()
{
    object pc = OBJECT_SELF;
    int side = GetLocalInt(pc, "kf_enlist");
    DeleteLocalInt(pc, "kf_enlist");
    object master = GetLocalObject(pc, "kf_console");
    if (!KfLiving(pc) || !GetIsPC(pc) || GetIsDM(pc) || !KfGuild(side)
        || GetLocalInt(master, "kf_guildmaster") != side || !KfNear(pc, master, 5.0)) return;
    if (!KfMayJoin(pc, side))
    {
        SendMessageToPC(pc, KfOath(side));
        return;
    }
    if (GetHitDice(pc) < PGS_GUILD_JOINING_LEVEL_REQUIREMENT)
    {
        SendMessageToPC(pc, "Do spolku lze vstoupit od 5. úrovně.");
        return;
    }
    if (GetPlayerGuildNumber(pc) > 0)
    {
        SendMessageToPC(pc, "Už máš zápis u spolku. Změnu členství vyřídíš přes Kroniku spolku.");
        return;
    }
    int guild = KfGuild(side);
    string title = KfName(side);
    string current = GetModuleGuildName(guild);
    if (current != "" && current != title)
    {
        SendMessageToPC(pc, "Tuto spisovou pozici už používá " + current + ".");
        return;
    }
    int founder = GetModuleGuildLeader(guild) == "" && GetModuleGuildMemberCount(guild) == 0;
    if (current == "")
    {
        if (GetModuleGuildCount() >= PGS_MAX_GUILD_COUNT)
        {
            SendMessageToPC(pc, "V kronice už je plný počet spolků.");
            return;
        }
        SetModuleGuildName(guild, title);
        SetModuleGuildPrivacyStatus(guild, "public");
        SetModuleGuildDescription(guild, "Spolek zapojený do války o ozvěny Nebeské koruny.");
        SetModuleGuildRankName(guild, 1, "Člen");
        SetModuleGuildRankName(guild, 2, "Voják");
        SetModuleGuildRankName(guild, 3, "Kadet");
        SetModuleGuildRankName(guild, 4, "Kapitán");
        SetModuleGuildRankName(guild, 5, "Důstojník");
        SetModuleGuildRankName(guild, 6, "Velitel");
        SetModuleGuildCount(GetModuleGuildCount() + 1);
        if (GetModuleMaxGuildNumber() < guild) SetModuleMaxGuildNumber(guild);
    }
    else if (!founder && (GetModuleGuildPrivacyStatus(guild) != "public" || GetModuleGuildJoiningFee(guild) > 0))
    {
        SendMessageToPC(pc, "Tento spolek přijímá přes svou Kroniku a její pozvánky.");
        return;
    }
    int rank = 1;
    if (founder)
    {
        rank = 6;
        SetModuleGuildLeader(guild, GetName(pc));
    }
    SetPlayerGuildNumber(pc, guild);
    SetPlayerGuildName(pc, title);
    SetPlayerGuildRank(pc, rank);
    SetPlayerSettingValue(pc, "Guild_Chat", TRUE);
    SetModuleGuildMemberCount(guild, GetModuleGuildMemberCount(guild) + 1);
    SetModuleRecentPGSActivity(GetName(pc) + " se zapsal do spolku " + title);
    if (!GetIsObjectValid(GetItemPossessedBy(pc, "GuildJournal"))) CreateItemOnObject("guildjournal", pc);
    SendMessageToPC(pc, "Kronika tě zapsala. Spolek " + title + ", hodnost " + GetModuleGuildRankName(guild, rank) + ".");
    PrintString("KFWAR|ENLIST|" + KfNum(side) + "|" + KfNum(rank));
}

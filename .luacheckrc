std = "lua51"
max_line_length = 160
self = false
codes = true
exclude_files = { ".luarocks", "lua_modules" }

-- WoW client globals the adapters use
local wow = {
  "ToadsLCDB", "ToadsLCCharDB", "SLASH_TOADSLC1", "SLASH_TOADSLC2", "SlashCmdList", "StaticPopupDialogs", "UISpecialFrames",
}
local wow_read = {
  "Ambiguate", "C_AddOns", "C_ChatInfo", "C_Timer", "CanInspect", "CheckInteractDistance", "ClearInspectPlayer",
  "CreateFrame", "DEFAULT_CHAT_FRAME", "EasyMenu", "Enum", "GameTooltip", "GetAddOnMetadata", "GetInstanceInfo",
  "GetBuildInfo", "GetItemIcon", "GetItemInfo", "GetItemInfoInstant", "GetLootSlotInfo", "GetLootSlotLink", "GetLootSourceInfo", "GetLootMethod", "IsMasterLooter", "C_PartyInfo", "GetLootThreshold", "GetMasterLootCandidate", "GiveMasterLoot",
  "GetLootSlotType", "LootSlotHasItem", "LOOT_SLOT_ITEM", "GetNumLootItems", "GetNumGroupMembers", "GetNumSubgroupMembers",
  "GetRealmName", "GetServerTime", "GetTalentTabInfo", "InCombatLockdown", "IsInGroup", "IsInInstance", "IsInRaid", "MenuUtil",
  "NotifyInspect", "RAID_CLASS_COLORS", "RANDOM_ROLL_RESULT", "RandomRoll", "RegisterAddonMessagePrefix",
  "SendAddonMessage", "SendChatMessage", "StaticPopup_Show", "TooltipDataProcessor", "UIParent", "UnitClass",
  "UnitIsConnected", "UnitIsGroupAssistant", "UnitGUID", "GetTime", "UnitIsGroupLeader", "UnitIsUnit", "UnitName", "UnitIsPlayer", "WOW_PROJECT_BURNING_CRUSADE_CLASSIC",
  "WOW_PROJECT_ID", "bit", "C_Container", "GetContainerNumSlots", "GetContainerItemInfo", "PickupContainerItem",
  "C_Item", "C_Traits", "C_SpecializationInfo", "C_ClassTalents", "Constants", "issecretvalue", "WOW_PROJECT_CAMELOT",
  "ClearCursor", "ClickTradeButton", "GetTradePlayerItemLink", "TradeFrameRecipientNameText", "NUM_BAG_SLOTS",
  "Minimap", "GetCursorPosition", "IsMouseButtonDown", "ERR_TRADE_COMPLETE", "ERR_TRADE_CANCELLED", "ChatFontNormal", "ACCEPT", "CANCEL", "tinsert", "date", "time", "_G", "geterrorhandler",
}

files["ToadsLC/adapters"] = { globals = wow, read_globals = wow_read }
files["ToadsLC/Init.lua"] = { globals = wow, read_globals = wow_read }
files["ToadsLC/core"] = { read_globals = { "date", "time", "bit" } }
files["spec"] = { std = "+busted", max_line_length = false, globals = { "_G" } }

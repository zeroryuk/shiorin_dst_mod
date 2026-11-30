local require = GLOBAL.require
local STRINGS = GLOBAL.STRINGS
local TUNING = GLOBAL.TUNING

-- The character select screen lines
STRINGS.CHARACTER_TITLES.shiorin_dst_mod = "The Archiver"
STRINGS.CHARACTER_NAMES.shiorin_dst_mod = "Shiori"
STRINGS.CHARACTER_DESCRIPTIONS.shiorin_dst_mod = [[
    󰀈 Can't be fixed
    󰀝 Vast knowledge
    󰀆 Hot Topic
    ]]
STRINGS.CHARACTER_QUOTES.shiorin_dst_mod = "\"Shiori~n!\""
STRINGS.CHARACTER_SURVIVABILITY.shiorin_dst_mod = "Questionable"

-- Custom Config Variables
-- shiorin_dst_mod's stats
TUNING.SHIORIN_DST_MOD_HEALTH = GetModConfigData("shiorin_dst_mod_health")
TUNING.SHIORIN_DST_MOD_HUNGER = GetModConfigData("shiorin_dst_mod_hunger")
TUNING.SHIORIN_DST_MOD_SANITY = GetModConfigData("shiorin_dst_mod_sanity")
TUNING.SHIORIN_DST_MOD_HUNGER_RATE = GetModConfigData("shiorin_dst_mod_hunger_rate")

TUNING.SHIORIN_DST_MOD_MS = GetModConfigData("shiorin_dst_mod_movespeed")
TUNING.SHIORIN_DST_MOD_DPS = GetModConfigData("shiorin_dst_mod_dmg")

TUNING.MODNAME = modname

-- Other settings
TUNING.SHIORIN_DST_MOD_HIDDEN = GetModConfigData("shiorin_dst_mod_clothes")

--VOICE
TUNING.SHIORIN_DST_MOD_VOICE = GetModConfigData("SHIORIN_DST_MOD_VOICE")
-- Language settings
TUNING.SHIORIN_DST_MOD_LANGUAGE = GetModConfigData("SHIORIN_DST_MOD_LANGUAGE")

if TUNING.SHIORIN_DST_MOD_LANGUAGE == "AUTO" then   
    if tostring(GLOBAL.LanguageTranslator.defaultlang) == "ja" or GLOBAL.Profile:GetLanguageID() == 20 then
        TUNING.SHIORIN_DST_MOD_LANGUAGE = "JP"
    -- TODO: Waiting for Corneille to translates these
    -- elseif GLOBAL.Profile:GetLanguageID() == 21 or GLOBAL.Profile:GetLanguageID() == 22 or GLOBAL.Profile:GetLanguageID() == 23 then
    --     TUNING.SHIORIN_DST_MOD_LANGUAGE = "CN"
    else
        TUNING.SHIORIN_DST_MOD_LANGUAGE = "EN"
    end
end

-- Custom speech strings
STRINGS.CHARACTERS.SHIORIN_DST_MOD = require "speech_shiorin_dst_mod"

-- The character's name as appears in-game 
STRINGS.NAMES.SHIORIN_DST_MOD = "Shiori"
STRINGS.SKIN_NAMES.shiorin_dst_mod_none = "Shiori"



-- Other languages
if TUNING.SHIORIN_DST_MOD_LANGUAGE == "EN" then
    STRINGS.NAMES.SHIORIN_DST_MOD = "Shiori"
    STRINGS.SKIN_NAMES.shiorin_dst_mod_none = "Shiori"
    --Items' names and descriptions

elseif TUNING.SHIORIN_DST_MOD_LANGUAGE == "CN" then  -- TODO: Waiting for Corneille to translates these
    STRINGS.NAMES.SHIORIN_DST_MOD = "Shiori"
    STRINGS.SKIN_NAMES.shiorin_dst_mod_none = "Shiori"
    --Items' names and descriptions
end

-- Custom starting inventory
TUNING.SHIORIN_DST_MOD_STARTING_ITEMS = GetModConfigData("SHIORIN_DST_MOD_STARTING_ITEMS")

--! STARTING ITEM TEMPLATE
-- if TUNING.SHIORIN_DST_MOD_STARTING_ITEMS == 0 then
--     TUNING.GAMEMODE_STARTING_ITEMS.DEFAULT.shiorin_dst_mod = {
--         "kiryuu_hat",
-- 		"asacoco_plugin",
--     }
--     TUNING.STARTING_ITEM_IMAGE_OVERRIDE["kiryuu_hat"] = 
--     {
--         atlas = "images/inventoryimages/kiryuu_hat.xml",
--         image = "kiryuu_hat.tex",
--     }
--     TUNING.STARTING_ITEM_IMAGE_OVERRIDE["asacoco_plugin"] = 
--     {
--         atlas = "images/inventoryimages/asacoco_plugin.xml",
--         image = "asacoco_plugin.tex",
--     }
-- elseif TUNING.SHIORIN_DST_MOD_STARTING_ITEMS == 1 then
--     TUNING.GAMEMODE_STARTING_ITEMS.DEFAULT.shiorin_dst_mod = {
--         "kiryuu_hat",
--     }
--     TUNING.STARTING_ITEM_IMAGE_OVERRIDE["kiryuu_hat"] = 
--     {
--         atlas = "images/inventoryimages/kiryuu_hat.xml",
--         image = "kiryuu_hat.tex",
--     }
-- else
--     TUNING.GAMEMODE_STARTING_ITEMS.DEFAULT.shiorin_dst_mod = {
--     }
-- end


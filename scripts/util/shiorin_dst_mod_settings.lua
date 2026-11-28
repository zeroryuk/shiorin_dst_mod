local require = GLOBAL.require
local STRINGS = GLOBAL.STRINGS
local TUNING = GLOBAL.TUNING

-- The character select screen lines
STRINGS.CHARACTER_TITLES.shiorin_dst_mod = "The SAMPLE"
STRINGS.CHARACTER_NAMES.shiorin_dst_mod = "SAMPLE"
STRINGS.CHARACTER_DESCRIPTIONS.shiorin_dst_mod = [[
    󰀈 SAMPLE
    󰀝 SAMPLE
    󰀆 SAMPLE
    ]]
STRINGS.CHARACTER_QUOTES.shiorin_dst_mod = "\"SAMPLE!\""
STRINGS.CHARACTER_SURVIVABILITY.shiorin_dst_mod = "SAMPLE"

-- Custom Config Variables
-- shiorin_dst_mod's stats
TUNING.shiorin_dst_mod_HEALTH = GetModConfigData("shiorin_dst_mod_health")
TUNING.shiorin_dst_mod_HUNGER = GetModConfigData("shiorin_dst_mod_hunger")
TUNING.shiorin_dst_mod_SANITY = GetModConfigData("shiorin_dst_mod_sanity")
TUNING.shiorin_dst_mod_HUNGER_RATE = GetModConfigData("shiorin_dst_mod_hunger_rate")

TUNING.shiorin_dst_mod_MS = GetModConfigData("shiorin_dst_mod_movespeed")
TUNING.shiorin_dst_mod_DPS = GetModConfigData("shiorin_dst_mod_dmg")

TUNING.MODNAME = modname

-- Other settings
TUNING.shiorin_dst_mod_HIDDEN = GetModConfigData("shiorin_dst_mod_clothes")

--VOICE
TUNING.shiorin_dst_mod_VOICE = GetModConfigData("shiorin_dst_mod_voice")
-- Language settings
TUNING.shiorin_dst_mod_LANGUAGE = GetModConfigData("shiorin_dst_mod_language")

if TUNING.shiorin_dst_mod_LANGUAGE == "AUTO" then   
    if tostring(GLOBAL.LanguageTranslator.defaultlang) == "ja" or GLOBAL.Profile:GetLanguageID() == 20 then
        TUNING.shiorin_dst_mod_LANGUAGE = "JP"
    -- TODO: Waiting for Corneille to translates these
    -- elseif GLOBAL.Profile:GetLanguageID() == 21 or GLOBAL.Profile:GetLanguageID() == 22 or GLOBAL.Profile:GetLanguageID() == 23 then
    --     TUNING.shiorin_dst_mod_LANGUAGE = "CN"
    else
        TUNING.shiorin_dst_mod_LANGUAGE = "EN"
    end
end

-- Custom speech strings
STRINGS.CHARACTERS.shiorin_dst_mod = require "speech_shiorin_dst_mod"

-- The character's name as appears in-game 
STRINGS.NAMES.shiorin_dst_mod = "SAMPLE"
STRINGS.SKIN_NAMES.shiorin_dst_mod_none = "SAMPLE"



-- Other languages
if TUNING.shiorin_dst_mod_LANGUAGE == "EN" then
    STRINGS.NAMES.shiorin_dst_mod = "SAMPLE"
    STRINGS.SKIN_NAMES.shiorin_dst_mod_none = "SAMPLE"
    --Items' names and descriptions

elseif TUNING.shiorin_dst_mod_LANGUAGE == "CN" then  -- TODO: Waiting for Corneille to translates these
    STRINGS.NAMES.shiorin_dst_mod = "SAMPLE"
    STRINGS.SKIN_NAMES.shiorin_dst_mod_none = "SAMPLE"
    --Items' names and descriptions
end

-- Custom starting inventory
TUNING.shiorin_dst_mod_STARTING_ITEMS = GetModConfigData("shiorin_dst_mod_starting_items")

--! STARTING ITEM TEMPLATE
-- if TUNING.shiorin_dst_mod_STARTING_ITEMS == 0 then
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
-- elseif TUNING.shiorin_dst_mod_STARTING_ITEMS == 1 then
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


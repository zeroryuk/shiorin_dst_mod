local require = GLOBAL.require
local STRINGS = GLOBAL.STRINGS
local TUNING = GLOBAL.TUNING

-- The character select screen lines
STRINGS.CHARACTER_TITLES.esctemplate = "The SAMPLE"
STRINGS.CHARACTER_NAMES.esctemplate = "SAMPLE"
STRINGS.CHARACTER_DESCRIPTIONS.esctemplate = [[
    󰀈 SAMPLE
    󰀝 SAMPLE
    󰀆 SAMPLE
    ]]
STRINGS.CHARACTER_QUOTES.esctemplate = "\"SAMPLE!\""
STRINGS.CHARACTER_SURVIVABILITY.esctemplate = "SAMPLE"

-- Custom Config Variables
-- Esctemplate's stats
TUNING.ESCTEMPLATE_HEALTH = GetModConfigData("esctemplate_health")
TUNING.ESCTEMPLATE_HUNGER = GetModConfigData("esctemplate_hunger")
TUNING.ESCTEMPLATE_SANITY = GetModConfigData("esctemplate_sanity")
TUNING.ESCTEMPLATE_HUNGER_RATE = GetModConfigData("esctemplate_hunger_rate")

TUNING.ESCTEMPLATE_MS = GetModConfigData("esctemplate_movespeed")
TUNING.ESCTEMPLATE_DPS = GetModConfigData("esctemplate_dmg")

TUNING.MODNAME = modname

-- Other settings
TUNING.ESCTEMPLATE_HIDDEN = GetModConfigData("esctemplate_clothes")

--VOICE
TUNING.ESCTEMPLATE_VOICE = GetModConfigData("esctemplate_voice")
-- Language settings
TUNING.ESCTEMPLATE_LANGUAGE = GetModConfigData("esctemplate_language")

if TUNING.ESCTEMPLATE_LANGUAGE == "AUTO" then   
    if tostring(GLOBAL.LanguageTranslator.defaultlang) == "ja" or GLOBAL.Profile:GetLanguageID() == 20 then
        TUNING.ESCTEMPLATE_LANGUAGE = "JP"
    -- TODO: Waiting for Corneille to translates these
    -- elseif GLOBAL.Profile:GetLanguageID() == 21 or GLOBAL.Profile:GetLanguageID() == 22 or GLOBAL.Profile:GetLanguageID() == 23 then
    --     TUNING.ESCTEMPLATE_LANGUAGE = "CN"
    else
        TUNING.ESCTEMPLATE_LANGUAGE = "EN"
    end
end

-- Custom speech strings
STRINGS.CHARACTERS.ESCTEMPLATE = require "speech_esctemplate"

-- The character's name as appears in-game 
STRINGS.NAMES.ESCTEMPLATE = "SAMPLE"
STRINGS.SKIN_NAMES.esctemplate_none = "SAMPLE"



-- Other languages
if TUNING.ESCTEMPLATE_LANGUAGE == "EN" then
    STRINGS.NAMES.ESCTEMPLATE = "SAMPLE"
    STRINGS.SKIN_NAMES.esctemplate_none = "SAMPLE"
    --Items' names and descriptions

elseif TUNING.ESCTEMPLATE_LANGUAGE == "CN" then  -- TODO: Waiting for Corneille to translates these
    STRINGS.NAMES.ESCTEMPLATE = "SAMPLE"
    STRINGS.SKIN_NAMES.esctemplate_none = "SAMPLE"
    --Items' names and descriptions
end

-- Custom starting inventory
TUNING.ESCTEMPLATE_STARTING_ITEMS = GetModConfigData("esctemplate_starting_items")

--! STARTING ITEM TEMPLATE
-- if TUNING.ESCTEMPLATE_STARTING_ITEMS == 0 then
--     TUNING.GAMEMODE_STARTING_ITEMS.DEFAULT.ESCTEMPLATE = {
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
-- elseif TUNING.ESCTEMPLATE_STARTING_ITEMS == 1 then
--     TUNING.GAMEMODE_STARTING_ITEMS.DEFAULT.ESCTEMPLATE = {
--         "kiryuu_hat",
--     }
--     TUNING.STARTING_ITEM_IMAGE_OVERRIDE["kiryuu_hat"] = 
--     {
--         atlas = "images/inventoryimages/kiryuu_hat.xml",
--         image = "kiryuu_hat.tex",
--     }
-- else
--     TUNING.GAMEMODE_STARTING_ITEMS.DEFAULT.ESCTEMPLATE = {
--     }
-- end


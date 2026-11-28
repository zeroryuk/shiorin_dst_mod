-- This information tells other players more about the mod
name = "Shiori"
description = [[
    󰀈 Hololive: Shiori 󰀈

    Stats:
        󰀍 150 󰀎 150 󰀓 150
    
    Perks:
        󰀈 Shiori
        󰀝 Shiori
		󰀆 Shiori
    
    There is a config if you want to change her perks and other stats
    
    Join Shiori here! 󰀈:
    "URL"
            ]]
author = "ZeroRyuk, CoolChilli"
version = "1.0.0" -- This is the version of the template. Change it to your own number.

-- This lets other players know if your mod is out of date, update it to match the current version in the game
api_version = 10

-- Compatible with Don't Starve Together
dst_compatible = true

-- Not compatible with Don't Starve
dont_starve_compatible = false
reign_of_giants_compatible = false
shipwrecked_compatible = false

-- Character mods are required by all clients
all_clients_require_mod = true 

icon_atlas = "modicon.xml"
icon = "modicon.tex"

-- The mod's tags displayed on the server list
server_filter_tags = {
"character",
"animation",
}

local function Title(title)
    return {
        name=title,
        hover = "",
        options={{description = "", data = 0}},
        default = 0,
        }
end
local sounds = {'walter', 'warly', 'wathgrithr', 'waxwell', 'webber', 'wendy', 'wickerbottom', 'willow', 'wilson', 'winnie', 'winona', 'wolfgang', 'woodie', 'wortox', 'wurt', 'wx78'}
local soundOptions = {}
for i = 1, #sounds, 1 do
		soundOptions[i] = {description=sounds[i],data=sounds[i]}
end
local keys = {"A","B","C","D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","W","X","Y","Z","F1","F2","F3","F4","F5","F6","F7","F8","F9","F10","F11","F12","LAlt","RAlt","LCtrl","RCtrl","LShift","RShift","Tab","Capslock","Space","Minus","Equals","Backspace","Insert","Home","Delete","End","Pageup","Pagedown","Print","Scrollock","Pause","Period","Slash","Semicolon","Leftbracket","Rightbracket","Backslash","Up","Down"}
local keylist = {}
local string = ""
for i = 1, #keys do
	if keys[i] == "Z" then
		keylist[i] = {description = keys[i].." (Default)", data = "KEY_"..string.upper(keys[i])}
	else
		keylist[i] = {description = keys[i], data = "KEY_"..string.upper(keys[i])}
	end
end

configuration_options = {
    Title("Language/言語"),
	{
		name = "shiorin_dst_mod_language", 
		label = "Language settings/言語設定",
		hover = "Set language for some speechs and descriptions.",
		options = 
		{
			{description = "Auto (Default)", data = "AUTO"},
			{description = "日本語", data = "JP", hover="固有パーク及びアイテムの台詞と説明のみ日本語翻訳対応"},
			-- {description = "中文", data = "CN", hover="Only translates perks and unique items to CN"}, -- TODO: Waiting for Corneille to translates these
			{description = "English", data = "EN"},
		},
		default = "AUTO",
	},
    Title(""),
    Title("Basic Stats"),
    {
		name = "shiorin_dst_mod_health",
		label = "Health 󰀍",
		hover = "How much health shiorin_dst_mod has?",
		options =	
		{
			{description = "50", data = 50},
			{description = "75", data = 75},
			{description = "100", data = 100},
			{description = "125", data = 125},
			{description = "150 (Default)", data = 150},
			{description = "175", data = 175},
			{description = "200", data = 200},
			{description = "225", data = 225},
			{description = "250", data = 250},
			{description = "275", data = 275},
			{description = "300", data = 300},
		},
		default = 150,
	},
	{
		name = "shiorin_dst_mod_hunger",
		label = "Hunger 󰀎",
		hover = "How much hunger shiorin_dst_mod has?",
		options =	
		{
			{description = "50", data = 50},
			{description = "75", data = 75},
			{description = "100", data = 100},
			{description = "125", data = 125},
			{description = "150 (Default)", data = 150},
			{description = "175", data = 175},
			{description = "200 ", data = 200},
			{description = "225", data = 225},
			{description = "250", data = 250},
			{description = "275", data = 275},
			{description = "300", data = 300},
		},
		default = 150,
	},
	{
		name = "shiorin_dst_mod_sanity",
		label = "Sanity 󰀓",
		hover = "How much sanity shiorin_dst_mod has?",
		options =	
		{
			{description = "50", data = 50},
			{description = "75", data = 75},
			{description = "100", data = 100},
			{description = "125", data = 125},
			{description = "150 (Default)", data = 150},
			{description = "175", data = 175},
			{description = "200", data = 200},
			{description = "225", data = 225},
			{description = "250", data = 250},
			{description = "275", data = 275},
			{description = "300", data = 300},
		},
		default = 150,
	},
	{
		name = "shiorin_dst_mod_hunger_rate",
		label = "Hunger Rate",
		hover = "How long shiorin_dst_mod takes to get hungry?",
		options =	
		{
			{description = "x0.1", data = 0.1},
			{description = "x0.2", data = 0.2},
			{description = "x0.3", data = 0.3},
			{description = "x0.4", data = 0.4},
			{description = "x0.5", data = 0.5},
			{description = "x0.6", data = 0.6},
			{description = "x0.7", data = 0.7},
			{description = "x0.8", data = 0.8},
			{description = "x0.9", data = 0.9},
			{description = "x1 (Default)", data = 1},
			{description = "x1.1", data = 1.1},
			{description = "x1.25", data = 1.25},
			{description = "x1.5", data = 1.5},
			{description = "x1.75", data = 1.75},
			{description = "x2", data = 2},
			{description = "x3", data = 3},
			{description = "x4", data = 4},
			{description = "x5", data = 5},
		},
		default = 1,	
	},
	{
		name = "shiorin_dst_mod_movespeed",
		label = "Movement Speed",
		hover = "How fast shiorin_dst_mod can run?",
		options =	
		{
			{description = "x0.1", data = 0.1},
			{description = "x0.2", data = 0.2},
			{description = "x0.3", data = 0.3},
			{description = "x0.4", data = 0.4},
			{description = "x0.5", data = 0.5},
			{description = "x0.6", data = 0.6},
			{description = "x0.7", data = 0.7},
			{description = "x0.8", data = 0.8},
			{description = "x0.9", data = 0.9},
			{description = "x1 (Default)", data = 1},
			{description = "x1.1", data = 1.1},
			{description = "x1.25", data = 1.25},
			{description = "x1.5", data = 1.5},
			{description = "x1.75", data = 1.75},
			{description = "x2", data = 2},
			{description = "x3", data = 3},
			{description = "x4", data = 4},
			{description = "x5", data = 5},
		},
		default = 1,	
	},
	{
		name = "shiorin_dst_mod_dmg",
		label = "Damage Multiplier",
		hover = "shiorin_dst_mod's attack damage multiplier.",
		options =	
		{
			{description = "x0.1", data = 0.1},
			{description = "x0.2", data = 0.2},
			{description = "x0.3", data = 0.3},
			{description = "x0.4", data = 0.4},
			{description = "x0.5", data = 0.5},
			{description = "x0.6", data = 0.6},
			{description = "x0.7", data = 0.7},
			{description = "x0.8", data = 0.8},
			{description = "x0.9", data = 0.9},
			{description = "x1 (Default)", data = 1},
			{description = "x1.1", data = 1.1},
			{description = "x1.25", data = 1.25},
			{description = "x1.5", data = 1.5},
			{description = "x1.75", data = 1.75},
			{description = "x2", data = 2},
			{description = "x3", data = 3},
			{description = "x4", data = 4},
			{description = "x5", data = 5},
		},
		default = 1,
	},
    Title(""),
    Title("Others"),
	{
		name = "shiorin_dst_mod_starting_items", 
		label = "Starting items",
		hover = "What items should shiorin_dst_mod starts with?",
		options = 
		{
			{description = "OPTION 1", data = 0},
			{description = "OPTION 2 (Default)", data = 1},
			{description = "Nothing", data = 2},
		},
		default = 1,
	},
	{
		name = "shiorin_dst_mod_voice",
		label = "Character Voice",
		hover = "What voice should shiorin_dst_mod use?",
		options = soundOptions,
		default = "willow",
	},
    {
		name = "shiorin_dst_mod_clothes", 
		label = "Hidden Ingame Armor",
		hover = "Hides your Armor/Outer Clothing and Hats",
		options = 
		{
			{description = "ON", data = true},
			{description = "OFF (Default)", data = false},
		},
		default = false,
	},
}
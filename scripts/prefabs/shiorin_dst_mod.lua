local MakePlayerCharacter = require "prefabs/player_common"
local HiddenArmor = require "modifications.shiorin_dst_mod_hidden_armor"

local assets = {
    Asset("SCRIPT", "scripts/prefabs/player_common.lua"),
}

local start_inv = {}
for k, v in pairs(TUNING.GAMEMODE_STARTING_ITEMS) do
    start_inv[string.lower(k)] = v.shiorin_dst_mod
end
local prefabs = FlattenTree(start_inv, true)

-- When the character is revived from human
local function onbecamehuman(inst)
	-- Set speed when not a ghost (optional)
	inst.components.locomotor:SetExternalSpeedMultiplier(inst, "shiorin_dst_mod_speed_mod", 1 * TUNING.SHIORIN_DST_MOD_MS)
end

local function onbecameghost(inst)
	-- Remove speed modifier when becoming a ghost
   inst.components.locomotor:RemoveExternalSpeedMultiplier(inst, "shiorin_dst_mod_speed_mod")
end

-- When loading or spawning the character
local function onload(inst)
    inst:ListenForEvent("ms_respawnedfromghost", onbecamehuman)
    inst:ListenForEvent("ms_becameghost", onbecameghost)

    if inst:HasTag("playerghost") then
        onbecameghost(inst)
    else
        onbecamehuman(inst)
    end
end


-- This initializes for both the server and client. Tags can be added here.
local common_postinit = function(inst) 
	-- Minimap icon
	inst.MiniMapEntity:SetIcon( "shiorin_dst_mod.tex" )

	HiddenArmor(inst)

	inst:AddTag("shiorin_dst_mod")
	inst:AddComponent("reader")

end

-- This initializes for the server only. Components are added here.
local master_postinit = function(inst)
	-- Set starting inventory
    inst.starting_inventory = start_inv[TheNet:GetServerGameMode()] or start_inv.default
	
	-- choose which sounds this character will play
	inst.soundsname = TUNING.SHIORIN_DST_MOD_VOICE
	
	if inst.soundsname == "wathgrithr" or inst.soundsname == "webber" then
		inst.talker_path_override = "dontstarve_DLC001/characters/"
	end
	
	-- Stats	
	inst.components.health:SetMaxHealth(TUNING.SHIORIN_DST_MOD_HEALTH)
	inst.components.hunger:SetMax(TUNING.SHIORIN_DST_MOD_HUNGER)
	inst.components.sanity:SetMax(TUNING.SHIORIN_DST_MOD_SANITY)
	
	-- Damage multiplier (optional)
    inst.components.combat.damagemultiplier = 1 * TUNING.SHIORIN_DST_MOD_DPS
	
	-- Hunger rate (optional)
	inst.components.hunger.hungerrate = 1 * TUNING.SHIORIN_DST_MOD_HUNGER_RATE  * TUNING.WILSON_HUNGER_RATE
	
	inst.OnLoad = onload
    inst.OnNewSpawn = onload
	
end

return MakePlayerCharacter("shiorin_dst_mod", prefabs, assets, common_postinit, master_postinit, prefabs)

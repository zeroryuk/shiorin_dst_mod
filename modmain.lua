PrefabFiles = {
	"shiorin_dst_mod",
	"shiorin_dst_mod_none",
    "shiorin_archive"
}

Assets = {
    Asset( "IMAGE", "images/saveslot_portraits/shiorin_dst_mod.tex" ),
    Asset( "ATLAS", "images/saveslot_portraits/shiorin_dst_mod.xml" ),

    Asset( "IMAGE", "images/selectscreen_portraits/shiorin_dst_mod.tex" ),
    Asset( "ATLAS", "images/selectscreen_portraits/shiorin_dst_mod.xml" ),
	
    Asset( "IMAGE", "images/selectscreen_portraits/shiorin_dst_mod_silho.tex" ),
    Asset( "ATLAS", "images/selectscreen_portraits/shiorin_dst_mod_silho.xml" ),

    Asset( "IMAGE", "bigportraits/shiorin_dst_mod.tex" ),
    Asset( "ATLAS", "bigportraits/shiorin_dst_mod.xml" ),
	
	Asset( "IMAGE", "images/map_icons/shiorin_dst_mod.tex" ),
	Asset( "ATLAS", "images/map_icons/shiorin_dst_mod.xml" ),
	
	Asset( "IMAGE", "images/avatars/avatar_shiorin_dst_mod.tex" ),
    Asset( "ATLAS", "images/avatars/avatar_shiorin_dst_mod.xml" ),
	
	Asset( "IMAGE", "images/avatars/avatar_ghost_shiorin_dst_mod.tex" ),
    Asset( "ATLAS", "images/avatars/avatar_ghost_shiorin_dst_mod.xml" ),
	
	Asset( "IMAGE", "images/avatars/self_inspect_shiorin_dst_mod.tex" ),
    Asset( "ATLAS", "images/avatars/self_inspect_shiorin_dst_mod.xml" ),
	
	Asset( "IMAGE", "images/names_shiorin_dst_mod.tex" ),
    Asset( "ATLAS", "images/names_shiorin_dst_mod.xml" ),
	
	Asset( "IMAGE", "images/names_gold_shiorin_dst_mod.tex" ),
    Asset( "ATLAS", "images/names_gold_shiorin_dst_mod.xml" ),

    Asset( "IMAGE", "images/inventoryimages/shiorin_dst_mod_tab.tex" ),
    Asset( "ATLAS", "images/inventoryimages/shiorin_dst_mod_tab.xml" ),
}

AddMinimapAtlas("images/map_icons/shiorin_dst_mod.xml")
AddMinimapAtlas("images/map_icons/shiorin_archive.xml")


modimport("scripts/util/shiorin_dst_mod_settings.lua")
modimport("scripts/util/shiorin_dst_mod_recipes.lua")
-- modimport("scripts/util/shiorin_dst_mod_skins.lua")
modimport("scripts/util/shiorin_dst_mod_postinit.lua")



-- The skins shown in the cycle view window on the character select screen.
-- A good place to see what you can put in here is in skinutils.lua, in the function GetSkinModes
local skin_modes = {
    { 
        type = "ghost_skin",
        anim_bank = "ghost",
        idle_anim = "idle", 
        scale = 0.75, 
        offset = { 0, -25 } 
    },
}

-- Add mod character to mod character list. Also specify a gender. Possible genders are MALE, FEMALE, ROBOT, NEUTRAL, and PLURAL.
AddModCharacter("shiorin_dst_mod", "FEMALE", skin_modes)


-- NOTE VERY IMPORTANT
-- REVIEW (FOR ALL OUTFITS) ALWAYS UPDATE shiorin_dst_mod_none.xml : Element name="shiorin_dst_mod_none.tex" ====>> Element name="shiorin_dst_mod_none_oval.tex"
-- REVIEW ALWAYS UPDATE names_gold_shiorin_dst_mod.xml : Element name="names_gold_shiorin_dst_mod.tex" ===>> Element name="shiorin_dst_mod.tex"

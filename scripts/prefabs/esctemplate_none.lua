local prefabs = {}

--NOTE BASE OUTFIT

table.insert(prefabs, CreatePrefabSkin("esctemplate_none",
{
	base_prefab = "esctemplate",
	build_name_override = "esctemplate",
	type = "base",
	rarity = "Character",
	rarity_modifier = "CharacterModifier",
	skins = {
		normal_skin = "esctemplate",
		ghost_skin = "ghost_esctemplate_build",
	},
	assets = {
		Asset( "ANIM", "anim/esctemplate.zip" ),
		Asset( "ANIM", "anim/ghost_esctemplate_build.zip" ),
	},
	skin_tags = { "BASE", "esctemplate", },
--	has_leg_boot = true,
	skip_item_gen = true,
	skip_giftable_gen = true,
}))
--NOTE OTHER OUTFITS

-- table.insert(prefabs, CreatePrefabSkin("esctemplate_shadow",
-- {
-- 	base_prefab = "esctemplate",
-- 	build_name_override = "esctemplate_shadow",
-- 	type = "base",
-- 	rarity = "Distinguished",
-- 	rarity_modifier = "Woven",
-- 	skip_item_gen = true,
-- 	skip_giftable_gen = true,
-- 	skin_tags = { "BASE", "esctemplate", },
-- 	skins = {
-- 		normal_skin = "esctemplate_shadow",
-- 		ghost_skin = "ghost_esctemplate_build",
-- 	},

-- 	assets = {
-- 		Asset( "ANIM", "anim/esctemplate_shadow.zip" ),
-- 		Asset( "ANIM", "anim/ghost_esctemplate_build.zip" ),
-- 	},

-- }))
-- table.insert(prefabs, CreatePrefabSkin("esctemplate_victorian",
-- {
-- 	base_prefab = "esctemplate",
-- 	build_name_override = "esctemplate_victorian",
-- 	type = "base",
-- 	rarity = "Distinguished",
-- 	rarity_modifier = "Woven",
-- 	skip_item_gen = true,
-- 	skip_giftable_gen = true,
-- 	skin_tags = { "BASE", "esctemplate",},
-- 	skins = {
-- 		normal_skin = "esctemplate_victorian",
-- 		ghost_skin = "ghost_esctemplate_build",
-- 	},

-- 	assets = {
-- 		Asset( "ANIM", "anim/esctemplate_victorian.zip" ),
-- 		Asset( "ANIM", "anim/ghost_esctemplate_build.zip" ),
-- 	},

-- }))
-- table.insert(prefabs, CreatePrefabSkin("esctemplate_survivor",
-- {
-- 	base_prefab = "esctemplate",
-- 	build_name_override = "esctemplate_survivor",
-- 	type = "base",
-- 	rarity = "Distinguished",
-- 	rarity_modifier = "Woven",
-- 	skip_item_gen = true,
-- 	skip_giftable_gen = true,
-- 	skin_tags = { "BASE", "esctemplate", },
-- 	skins = {
-- 		normal_skin = "esctemplate_survivor",
-- 		ghost_skin = "ghost_esctemplate_build",
-- 	},

-- 	assets = {
-- 		Asset( "ANIM", "anim/esctemplate_survivor.zip" ),
-- 		Asset( "ANIM", "anim/ghost_esctemplate_build.zip" ),
-- 	},

-- }))
--
return unpack(prefabs)
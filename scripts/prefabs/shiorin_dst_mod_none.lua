local prefabs = {}

--NOTE BASE OUTFIT

table.insert(prefabs, CreatePrefabSkin("shiorin_dst_mod_none",
{
	base_prefab = "shiorin_dst_mod",
	build_name_override = "shiorin_dst_mod",
	type = "base",
	rarity = "Character",
	rarity_modifier = "CharacterModifier",
	skins = {
		normal_skin = "shiorin_dst_mod",
		ghost_skin = "ghost_shiorin_dst_mod_build",
	},
	assets = {
		Asset( "ANIM", "anim/shiorin_dst_mod.zip" ),
		Asset( "ANIM", "anim/ghost_shiorin_dst_mod_build.zip" ),
	},
	skin_tags = { "BASE", "shiorin_dst_mod", },
--	has_leg_boot = true,
	skip_item_gen = true,
	skip_giftable_gen = true,
}))
--NOTE OTHER OUTFITS

-- table.insert(prefabs, CreatePrefabSkin("shiorin_dst_mod_shadow",
-- {
-- 	base_prefab = "shiorin_dst_mod",
-- 	build_name_override = "shiorin_dst_mod_shadow",
-- 	type = "base",
-- 	rarity = "Distinguished",
-- 	rarity_modifier = "Woven",
-- 	skip_item_gen = true,
-- 	skip_giftable_gen = true,
-- 	skin_tags = { "BASE", "shiorin_dst_mod", },
-- 	skins = {
-- 		normal_skin = "shiorin_dst_mod_shadow",
-- 		ghost_skin = "ghost_shiorin_dst_mod_build",
-- 	},

-- 	assets = {
-- 		Asset( "ANIM", "anim/shiorin_dst_mod_shadow.zip" ),
-- 		Asset( "ANIM", "anim/ghost_shiorin_dst_mod_build.zip" ),
-- 	},

-- }))
-- table.insert(prefabs, CreatePrefabSkin("shiorin_dst_mod_victorian",
-- {
-- 	base_prefab = "shiorin_dst_mod",
-- 	build_name_override = "shiorin_dst_mod_victorian",
-- 	type = "base",
-- 	rarity = "Distinguished",
-- 	rarity_modifier = "Woven",
-- 	skip_item_gen = true,
-- 	skip_giftable_gen = true,
-- 	skin_tags = { "BASE", "shiorin_dst_mod",},
-- 	skins = {
-- 		normal_skin = "shiorin_dst_mod_victorian",
-- 		ghost_skin = "ghost_shiorin_dst_mod_build",
-- 	},

-- 	assets = {
-- 		Asset( "ANIM", "anim/shiorin_dst_mod_victorian.zip" ),
-- 		Asset( "ANIM", "anim/ghost_shiorin_dst_mod_build.zip" ),
-- 	},

-- }))
-- table.insert(prefabs, CreatePrefabSkin("shiorin_dst_mod_survivor",
-- {
-- 	base_prefab = "shiorin_dst_mod",
-- 	build_name_override = "shiorin_dst_mod_survivor",
-- 	type = "base",
-- 	rarity = "Distinguished",
-- 	rarity_modifier = "Woven",
-- 	skip_item_gen = true,
-- 	skip_giftable_gen = true,
-- 	skin_tags = { "BASE", "shiorin_dst_mod", },
-- 	skins = {
-- 		normal_skin = "shiorin_dst_mod_survivor",
-- 		ghost_skin = "ghost_shiorin_dst_mod_build",
-- 	},

-- 	assets = {
-- 		Asset( "ANIM", "anim/shiorin_dst_mod_survivor.zip" ),
-- 		Asset( "ANIM", "anim/ghost_shiorin_dst_mod_build.zip" ),
-- 	},

-- }))
--
return unpack(prefabs)
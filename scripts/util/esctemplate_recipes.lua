local Ingredient = GLOBAL.Ingredient
local TECH = GLOBAL.TECH
local RECIPETABS = GLOBAL.RECIPETABS

-- NOTE Change images and items when you got them 

-- NOTE Custom Crafting Tab
local esctemplate_tab = AddRecipeTab("SAMPLE TAB NAME", 99, "images/inventoryimages/esctemplate_tab.xml", "esctemplate_tab.tex", "esctemplate")

-- NOTE SAMPLE RECIPETABS

-- if TUNING.KAICHOU_KIRYUU_HAT_RECIPE == 0 then
-- 	AddRecipe("kiryuu_hat",
--     {
--         Ingredient("purplegem", 1),
--         Ingredient("footballhat", 1),
--         Ingredient("houndstooth", 5) ,
--     },
-- 	kaichou_tab, TECH.NONE, nil, nil, nil, 1, "kaichou", "images/inventoryimages/kiryuu_hat.xml", "kiryuu_hat.tex")
-- elseif TUNING.KAICHOU_KIRYUU_HAT_RECIPE == 1 then
-- 	AddRecipe("kiryuu_hat",
--     {
--         Ingredient("dragon_scales", 1),
--         Ingredient("footballhat", 1),
--         Ingredient("houndstooth", 5) ,
--     },
-- 	kaichou_tab, TECH.NONE, nil, nil, nil, 1, "kaichou", "images/inventoryimages/kiryuu_hat.xml", "kiryuu_hat.tex")
-- else
--     AddRecipe("kiryuu_hat",
--     {
--         Ingredient("dragon_scales", 1),
--         Ingredient("footballhat", 1),
--         Ingredient("purplegem", 3) ,
--     },
-- 	kaichou_tab, TECH.NONE, nil, nil, nil, 1, "kaichou", "images/inventoryimages/kiryuu_hat.xml", "kiryuu_hat.tex")
-- end  
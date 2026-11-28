-- NOTE CHARACTER POSTINIT

AddPlayerPostInit(function(inst)
	if inst.prefab ~= "esctemplate" then
        -- DO SOMETHING ON PLAYER ACTIVATE eg: Greetings
        -- inst:ListenForEvent("playeractivated",function (inst)
        -- end)
    end
end)

-- NOTE PREFAB POSTINIT

-- AddPrefabPostInit("prefab_name",
-- function (inst)
-- end
-- )
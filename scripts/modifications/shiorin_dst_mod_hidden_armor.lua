local function hidden(inst)
    	--Hides Armor and Hat
	if TUNING.shiorin_dst_mod_HIDDEN then
		inst:ListenForEvent("equip", function()
			inst.AnimState:ClearOverrideSymbol("swap_hat")
			inst.AnimState:Show("hair")
			inst.AnimState:ClearOverrideSymbol("swap_body")
			inst.AnimState:Show("body")
		end)
	end
end
return hidden
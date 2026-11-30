local assets =
{
    Asset("ANIM", "anim/shiorin_grimoire.zip"),
    Asset("ANIM", "anim/swap_shiorin_grimoire.zip"),
    Asset("ANIM", "anim/floating_items.zip"),

    Asset("IMAGE", "images/inventoryimages/shiorin_grimoire.tex" ),
    Asset("ATLAS", "images/inventoryimages/shiorin_grimoire.xml"),
}

local function on_uses_finished(inst)
    if inst.components.inventoryitem.owner ~= nil then
        inst.components.inventoryitem.owner:PushEvent("toolbroke", { tool = inst })
    end
    inst:Remove()
end

local function on_equipped(inst, equipper)
    equipper.AnimState:OverrideSymbol("swap_object", "swap_shiorin_grimoire", "swap_shiorin_grimoire")
    equipper.AnimState:Show("ARM_carry")
    equipper.AnimState:Hide("ARM_normal")
end

local function on_unequipped(inst, equipper)
    equipper.AnimState:Hide("ARM_carry")
    equipper.AnimState:Show("ARM_normal")
end

local FLOATER_SWAP_DATA = {sym_build = "swap_shiorin_grimoire"}
local function shiorin_grimoire()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddNetwork()

    MakeInventoryPhysics(inst)

    inst:AddTag("weapon")
  
    inst.AnimState:SetBank("shiorin_grimoire")
    inst.AnimState:SetBuild("shiorin_grimoire")
    inst.AnimState:PlayAnimation("idle")

    MakeInventoryFloatable(inst, "med", 0.05, {1.1, 0.5, 1.1}, true, -9, FLOATER_SWAP_DATA)

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    -------

    inst:AddComponent("weapon")
    inst.components.weapon:SetDamage(TUNING.shiorin_grimoire_DMG)

    -------
    inst:AddComponent("tool")
    inst.components.tool:SetAction(ACTIONS.HAMMER)

    -------

    if TUNING.shiorin_grimoire_DUR ~= 9999 ~= 9999 then
        inst:AddComponent("finiteuses")
        inst.components.finiteuses:SetMaxUses(TUNING.shiorin_grimoire_DUR)
        inst.components.finiteuses:SetUses(TUNING.shiorin_grimoire_DUR)
        inst.components.finiteuses:SetOnFinished(on_uses_finished)
        inst.components.finiteuses:SetConsumption(ACTIONS.HAMMER, 1)
    end

    -------

    inst:AddComponent("inspectable")

    -------

    inst:AddComponent("inventoryitem")
    inst.components.inventoryitem.imagename = "shiorin_grimoire"
    inst.components.inventoryitem.atlasname = "images/inventoryimages/shiorin_grimoire.xml"
    -------

    inst:AddComponent("tradable")

    -------

    inst:AddComponent("equippable")
    inst.components.equippable:SetOnEquip(on_equipped)
    inst.components.equippable:SetOnUnequip(on_unequipped)
    
    return inst
end

return Prefab("shiorin_grimoire", shiorin_grimoire, assets)

require "prefabutil"
-- local miko_omikuji = require "modifications.miko_omikuji"
-- local check_blessings = require "modifications.miko_check_buff"

local ARCHIVE_SCALING = 2.2
local ARCHIVE_TRANSFORM_SCALING = 1.6
function Default_PlayAnimation(inst, anim, loop)
    inst.AnimState:PlayAnimation(anim, loop)
end

function Default_PushAnimation(inst, anim, loop)
    inst.AnimState:PushAnimation(anim, loop)
end

--#region TRADER

local function ontrade(inst, item, giver)
    -- inst.SoundEmitter:PlaySound("dontstarve/common/wardrobe_close")
    local result = miko_omikuji(inst,giver)
    if result == "good" then
        inst.SoundEmitter:PlaySound("dontstarve_DLC001/creatures/catcoon/pounce")
        inst:_PlayAnimation("goodluck")
        inst:_PushAnimation("idle", true)
    elseif result == "bad" then
        inst.SoundEmitter:PlaySound("dontstarve_DLC001/creatures/catcoon/yawn")
        inst:_PlayAnimation("badluck")
        inst:_PushAnimation("idle", true)
    else
        inst.SoundEmitter:PlaySound("dontstarve_DLC001/creatures/catcoon/death")
        inst:_PlayAnimation("idle",true)
    end
    check_blessings(inst,giver)
end

local function OnGetItemFromPlayer(inst, giver, item)
    -- if item.prefab == "goldnugget" then
    --     inst.SoundEmitter:PlaySound("dontstarve/common/wardrobe_open")
    --     -- inst:_PlayAnimation("bless")
    --     -- inst:_PushAnimation("idle", true)
    --     inst:DoTaskInTime(0.5, ontrade, item, giver)
    -- end
end

local function OnRefuseItem(inst, giver, item)
    -- if inst.components.talker then
    --     local buffs = giver.components.debuffable:GetDebugString()
    --     if string.find(buffs, "buff_miko") and item == "goldnugget" then
    --         inst.components.talker:Say(TUNING.shiorin_archive_LIMIT_USE_ONCE_A_DAY_SPEECH)
    --     else
    --         inst.components.talker:Say(TUNING.shiorin_archive_NEED_GOLD_SPEECH)
    --     end
    --     inst.SoundEmitter:PlaySound("dontstarve_DLC001/creatures/catcoon/hiss")
    -- end
end

local function AbleToAcceptTest(inst, item, giver)
	-- if item.prefab == "goldnugget" then
	-- 	local success = not inst:HasTag("burnt")
	-- 	if not success then
	-- 		OnRefuseItem(inst, giver, item)      
	-- 	end
    --     local buffs = giver.components.debuffable:GetDebugString()
    --     if string.find(buffs, "buff_miko") then
    --         inst:DoTaskInTime(1,function ()
    --             check_blessings(inst,giver)
    --         end)
    --         inst.SoundEmitter:PlaySound("dontstarve_DLC001/creatures/catcoon/hiss")
    --         success = false
    --     end
    --     return success
	-- end
	-- return true
end

local function AcceptTest(inst, item, giver)
    -- return item.prefab == "goldnugget"
end

--#endregion

local function onhammered(inst, worker)
    if inst.components.burnable ~= nil and inst.components.burnable:IsBurning() then
        inst.components.burnable:Extinguish()
    end
    inst.components.lootdropper:DropLoot()
    local fx = SpawnPrefab("collapse_big")
    fx.Transform:SetPosition(inst.Transform:GetWorldPosition())
    fx:SetMaterial("wood")
    inst:Remove()
end

local function onhit(inst)
    if not inst:HasTag("burnt") then
        inst:_PlayAnimation("hit")
        inst:_PushAnimation("idle", true)
    end
end

local function onsave(inst, data)
    if inst:HasTag("burnt") or (inst.components.burnable ~= nil and inst.components.burnable:IsBurning()) then
        data.burnt = true
    end
end

local function onload(inst, data)
    if data ~= nil and data.burnt then
        inst.components.burnable.onburnt(inst)
        inst:RemoveTag("shelter")
    end
end

local function createmachine(name)
    local assets =
    {
        Asset("ANIM", "anim/"..name..".zip"),
        Asset("ATLAS", "images/inventoryimages/"..name..".xml"),
        Asset("IMAGE", "images/inventoryimages/"..name..".tex"),
        Asset( "IMAGE", "images/map_icons/"..name..".tex" ),
        Asset( "ATLAS", "images/map_icons/"..name..".xml" ),
    }

    local prefabs =
    {
        "collapse_big",
    }

    local function onbuilt(inst, data)
        inst:_PlayAnimation("place")
        inst:_PushAnimation("idle", true)
        inst.SoundEmitter:PlaySound("dontstarve/common/researchmachine_lvl1_place")
    end

    local function fn()
        local inst = CreateEntity()

        inst.entity:AddTransform()
        inst.entity:AddAnimState()
        inst.entity:AddMiniMapEntity()
        inst.entity:AddSoundEmitter()
        inst.entity:AddNetwork()

        MakeObstaclePhysics(inst, ARCHIVE_SCALING/2)

        inst.Transform:SetScale(ARCHIVE_TRANSFORM_SCALING,ARCHIVE_TRANSFORM_SCALING,ARCHIVE_TRANSFORM_SCALING)
        inst.AnimState:SetScale(ARCHIVE_SCALING/ARCHIVE_TRANSFORM_SCALING,ARCHIVE_SCALING/ARCHIVE_TRANSFORM_SCALING)
        
        inst.MiniMapEntity:SetPriority(5)
        inst.MiniMapEntity:SetIcon(name..".tex")

        inst.AnimState:SetBank(name)
        inst.AnimState:SetBuild(name)
        inst.AnimState:PlayAnimation("idle",true)

        if not TUNING.ENABLE_ARCHIVE_UNDESTROYABLE then
            inst:AddTag("structure")
        end
        inst:AddTag("trader")
        inst:AddTag("shelter")
        inst:AddTag("antlion_sinkhole_blocker")

        MakeSnowCoveredPristine(inst)

        inst.entity:SetPristine()

        if not TheWorld.ismastersim then
            return inst
        end


        inst:AddComponent("inspectable")

        inst:AddComponent("talker")

        inst:AddComponent("trader")



        inst.components.trader:SetAbleToAcceptTest(AbleToAcceptTest)
        inst.components.trader:SetAcceptTest(AcceptTest)
        inst.components.trader.onaccept = OnGetItemFromPlayer
        inst.components.trader.onrefuse = OnRefuseItem

        inst:ListenForEvent("onbuilt", onbuilt)

        inst:AddComponent("lootdropper")
        inst:AddComponent("workable")
        inst.components.workable:SetWorkAction(ACTIONS.HAMMER)
        inst.components.workable:SetWorkLeft(4)
        inst.components.workable:SetOnFinishCallback(onhammered)
        inst.components.workable:SetOnWorkCallback(onhit)
        MakeSnowCovered(inst)

        MakeLargeBurnable(inst, nil, nil, true)
        MakeLargePropagator(inst)

        inst.OnSave = onsave
        inst.OnLoad = onload

        inst:AddComponent("hauntable")
        inst.components.hauntable:SetHauntValue(TUNING.HAUNT_TINY)

        inst._PlayAnimation = Default_PlayAnimation
        inst._PushAnimation = Default_PushAnimation

        return inst
    end
    return Prefab(name, fn, assets, prefabs)
end


--------------------------------------------------------------------------

--Using old prefab names
return createmachine("shiorin_archive"),
    MakePlacer("shiorin_archive_placer", "shiorin_archive", "shiorin_archive", "idle",false,nil,nil,ARCHIVE_SCALING)

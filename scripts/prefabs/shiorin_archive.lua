require "prefabutil"
local TechTree = require("techtree")
local SHIORITREE = TechTree.Create({
                SCIENCE = 2,
                MAGIC = 3,
            })
local ARCHIVE_SCALING = 1.2
local ARCHIVE_TRANSFORM_SCALING = 1.2
function Default_PlayAnimation(inst, anim, loop)
    inst.AnimState:PlayAnimation(anim, loop)
end

function Default_PushAnimation(inst, anim, loop)
    inst.AnimState:PushAnimation(anim, loop)
end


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
        inst:_PlayAnimation("craft")
        inst:_PushAnimation("active", true)
        inst.SoundEmitter:PlaySound("dontstarve/ghost/ghost_use_bloodpump")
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
    local x,y,z = inst.Transform:GetWorldPosition()
    inst.Transform:SetPosition(x,y+1,z)
end

local function onturnon(inst)
    if inst._activetask == nil and not inst:HasTag("burnt") then
        if inst.AnimState:IsCurrentAnimation("place") then
            inst.AnimState:PushAnimation("active", true)
        else
            inst.AnimState:PlayAnimation("active", true)
        end
        if not inst.SoundEmitter:PlayingSound("proximity_loop") then
            inst.SoundEmitter:PlaySound("dontstarve/ghost/ghost_howl_LP", "proximity_loop")
        end
    end
end

local function onturnoff(inst)
    if inst._activetask == nil and not inst:HasTag("burnt") then
        inst.AnimState:PushAnimation("idle", true)
        inst.SoundEmitter:KillSound("proximity_loop")
    end
end

local function doneact(inst)
    inst._activetask = nil
    if not inst:HasTag("burnt") then
        if inst.components.prototyper.on then
            onturnon(inst)
        else
            onturnoff(inst)
        end
    end
end

local function doonact(inst)--, soundprefix)
    if inst._activecount > 1 then
        inst._activecount = inst._activecount - 1
    else
        inst._activecount = 0
        inst.SoundEmitter:KillSound("sound")
    end
    --inst.SoundEmitter:PlaySound("dontstarve/common/researchmachine_"..soundprefix.."_ding")
end


local function onactivate(inst)
    if not inst:HasTag("burnt") then
        inst.AnimState:PlayAnimation("active", true)
        if not inst.SoundEmitter:PlayingSound("sound") then
            inst.SoundEmitter:PlaySound("dontstarve/common/rebirth_amulet_raise","sound")
            inst.SoundEmitter:SetVolume("sound", 0.5) -- TODO(JBK): Remove this line after audio engineer lowers this in the source sound file.
        end
        inst._activecount = inst._activecount + 1
        inst:DoTaskInTime(2.5, doonact)--, soundprefix)
        if inst._activetask ~= nil then
            inst._activetask:Cancel()
        end
        inst._activetask = inst:DoTaskInTime(inst.AnimState:GetCurrentAnimationLength() + 2 * FRAMES, doneact)
    end
end

local function onbuilt(inst, data)
    inst.AnimState:PlayAnimation("place")
    inst.AnimState:PushAnimation("idle", false)
    inst.SoundEmitter:PlaySound("wickerbottom_rework/bookstation/place")
    local x,y,z = inst.Transform:GetWorldPosition()
    inst.Transform:SetPosition(x,y+1,z)
end

local function onopen(inst)
    if not inst:HasTag("burnt") then
        inst.AnimState:PlayAnimation("hit")
        inst.AnimState:PushAnimation(inst.components.prototyper.on and "proximity_loop" or "idle", inst.components.prototyper.on)
        inst.SoundEmitter:PlaySound("dontstarve/wilson/chest_open")
    end
end

local function onclose(inst)
    if not inst:HasTag("burnt") then
        inst.AnimState:PlayAnimation("hit")
        inst.AnimState:PushAnimation(inst.components.prototyper.on and "proximity_loop" or "idle", inst.components.prototyper.on)
        inst.SoundEmitter:PlaySound("dontstarve/wilson/chest_close")
    end
end


local function createmachine(name)
    local assets =
    {
        Asset("ANIM", "anim/"..name..".zip"),
        Asset("ATLAS", "images/inventoryimages/"..name..".xml"),
        Asset("IMAGE", "images/inventoryimages/"..name..".tex"),
        Asset("IMAGE", "images/map_icons/"..name..".tex" ),
        Asset("ATLAS", "images/map_icons/"..name..".xml" ),
        Asset("SOUND", "sound/common.fsb"),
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
        inst.entity:AddDynamicShadow()


        MakeObstaclePhysics(inst, ARCHIVE_SCALING/2)

        inst.DynamicShadow:SetSize(6, 2)

        inst.Transform:SetScale(ARCHIVE_TRANSFORM_SCALING,ARCHIVE_TRANSFORM_SCALING,ARCHIVE_TRANSFORM_SCALING)
        inst.AnimState:SetScale(ARCHIVE_SCALING/ARCHIVE_TRANSFORM_SCALING,ARCHIVE_SCALING/ARCHIVE_TRANSFORM_SCALING)
        inst.MiniMapEntity:SetPriority(5)
        inst.MiniMapEntity:SetIcon(name..".tex")

        inst.AnimState:SetBank(name)
        inst.AnimState:SetBuild(name)
        inst.AnimState:PlayAnimation("idle",true)

        if not TUNING.ENABLE_SHAMUSHO_UNDESTROYABLE then
            inst:AddTag("structure")
        end
        inst:AddTag("shelter")
        inst:AddTag("antlion_sinkhole_blocker")
        inst:AddTag("structure")
        inst:AddTag("giftmachine")
        inst:AddTag("prototyper")

        MakeSnowCoveredPristine(inst)

        inst.entity:SetPristine()

        if not TheWorld.ismastersim then
            return inst
        end
        inst._activecount = 0

        inst:AddComponent("inspectable")

        inst:AddComponent("talker")

        inst:AddComponent("prototyper")
        inst.components.prototyper.onturnon = onturnon
        inst.components.prototyper.onturnoff = onturnoff
        inst.components.prototyper.trees = SHIORITREE
        inst.components.prototyper.onactivate = onactivate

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

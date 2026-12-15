local slot0_0, slot1_0
slot0_0 = class("IslandHandCollectUnit", import(".IslandSlotBaseUnit"))
slot1_0 = require("Framework.toLua.UnityEngine.Vector3")

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot1, slot2)

	slot0.slotData = slot0.data.slotData
	slot0.formulaId = pg.island_production_slot[slot0.slotData.configId].formula[1]
	slot0.maxHp = pg.island_formula[slot0.formulaId].hitpoint
	slot0.currentHp = slot0.maxHp
end

slot0_0.OnAttach = function(slot0, slot1)
	slot0_0.super.OnAttach(slot0, slot1)

	slot0._tf = slot0._go.transform
end

slot0_0.OnStart = function(slot0)
	slot0:UpdateHandCollet()
end

slot0_0.LoadEffectItem = function(slot0_1)
	local slot1, slot3_1, slot4_1
	slot1 = pg.island_formula[slot0_1.formulaId]
	slot3_1 = slot1_0(slot1.vfx_offset[1][1], slot1.vfx_offset[1][2], slot1.vfx_offset[1][3])
	slot4_1 = Quaternion.Euler(slot1.vfx_offset[2][1], slot1.vfx_offset[2][2], slot1.vfx_offset[2][3])
	slot0_1.effectPath = pg.island_unit_item[slot1.collectable_vfx].model

	slot0_1:LoadSceneEffectItemRes(slot0_1.effectPath, function (slot0)
		setParent(slot0, slot0_1:GetView().root)

		slot0_1.effectGo = slot0
		slot0_1.effectGo.transform.position = slot0_1._tf:TransformPoint(slot3_1)
		slot0_1.effectGo.transform.rotation = slot0_1._tf.rotation * slot4_1
	end)
end

slot0_0.UpdateHandCollet = function(slot0)
	if slot0.slotData:GetCanCollectTimeStamps() <= 0 then
		slot0.hasEffect = true

		slot0:LoadEffectItem()
	else
		if slot0.hasEffect and slot0.effectGo then
			slot0:UnLoadSceneItemRes(slot0.effectPath, slot0.effectGo)
		end

		slot0.hasEffect = false
	end
end

slot0_0.GetToolId = function(slot0)
	slot3 = nil
	slot4 = getProxy(IslandProxy):GetIsland():GetAblityAgency()

	for slot8, slot9 in ipairs(pg.island_production_place[pg.island_production_slot[slot0.slotData.configId].place].tool_list) do
		if pg.island_animation_attachments[slot9].unlock == 0 then
			slot3 = slot9
		end

		if slot4:IsUnlockCollectTool(slot9) then
			slot3 = slot9
		end
	end

	return slot3
end

slot0_0.GetAnimatorTrigger = function(slot0)
	if pg.island_production_slot[slot0.slotData.configId].place == IslandProductConst.MinePlaceId then
		return IslandConst.MINING_FLAG
	else
		return IslandConst.LOP_FLAG
	end
end

slot0_0.TakeDamage = function(slot0, slot1)
	if slot0.currentHp then
		slot0.currentHp = slot0.currentHp - slot1
	end
end

slot0_0.ResetHp = function(slot0)
	slot0.currentHp = slot0.maxHp
end

slot0_0.CheckCanStartColloct = function(slot0)
	if not (slot0.slotData:GetCanCollectTimeStamps() == 0) then
		slot2 = slot0.slotData
		slot3 = pg.TimeMgr.GetInstance()
		slot6 = pg.TipsMgr.GetInstance()

		slot6:ShowTips(i18n("island_production_log_recover", (function (slot0)
			return string.format("%02d:%02d:%02d", math.floor(slot0 / 3600), math.floor(slot0 % 3600 / 60), slot0 % 60)
		end)(slot2:GetCanCollectTimeStamps() - slot3:GetServerTime())))

		return false
	end

	return true
end

slot0_0.GetHudInfo = function(slot0)
	local slot1, slot2, slot3
	slot1 = {}

	if not slot0.slotData then
		slot1.needShowHud = false

		return slot1
	end

	slot1.needShowHud = true
	slot2 = pg.island_formula[slot0.formulaId]
	slot1.name = slot2.name
	slot3 = slot0.slotData:GetCanCollectTimeStamps() == 0 and 1 or 0
	slot1.numProcess = string.format("%d/%d", slot3, 1)
	slot1.itemIcon = "island/" .. pg.island_item_data_template[slot2.item_id].icon

	if slot3 == 0 then
		slot1.process = 0
	elseif slot0.maxHp ~= 0 then
		slot1.process = slot0.currentHp / slot0.maxHp
	end

	return slot1
end

slot0_0.TakeAttack = function(slot0)
	slot1 = pg.island_formula[slot0.formulaId]

	slot0:NotifiyIsland(IslandProxy.GEN_RECYCLEITEM, {
		id = slot0.id,
		unitId = slot1.affected_vfx[1],
		position = slot0.position,
		rotation = slot0.rotation,
		recycleAssetType = IslandDelayRecycleUnitBuilder.RecycleType.ProductEffect,
		delayRecycleTime = slot1.affected_vfx[2],
		behaviourTree = {}
	})

	if slot0.maxHp ~= 0 then
		slot0:TakeDamage(pg.island_animation_attachments[slot0:GetToolId()].attack)
		slot0:NotifiyCore(ISLAND_EVT.UPDATE_HUD, tonumber(slot0.id))

		if slot0.currentHp < 0 then
			slot0.slotData:StartColloct()
		end
	else
		slot0.slotData:StartColloct()
	end
end

slot0_0.OnDispose = function(slot0)
	slot0_0.super.OnDispose(slot0)

	if slot0.effectGo then
		slot0:UnLoadSceneItemRes(slot0.effectPath, slot0.effectGo)
	end

	slot0.hasEffect = false
end

return slot0_0

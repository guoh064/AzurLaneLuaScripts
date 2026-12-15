local slot0_0
slot0_0 = class("IslandDelegateEffectMgr", import(".IslandBaseUnit"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.effectPath = pg.island_unit_item[1018].model
	slot0.selectEffectPath = pg.island_unit_item[1019].model
	slot0.effectDic = {}
	slot0.effectIsShow = {}
end

slot0_0.LoadDelegatePreviewRole = function(slot0_1, slot1, slot2)
	local slot3, slot5, slot7, slot4_1, slot6_1
	slot0_1.modelData = slot1
	slot3 = pg.island_world_objects[slot2].param.position
	slot4_1 = Vector3(slot3[1], slot3[2], slot3[3])
	slot5 = pg.island_world_objects[slot2].param.rotation
	slot6_1 = Vector3(slot5[1], slot5[2], slot5[3])
	slot7 = slot0_1:GetPoolMgr()

	slot7:GetCharacter(slot1.model, slot1.animator, function (slot0)
		slot0_1.role = slot0
		slot0_1.role.transform.eulerAngles = slot6_1
		slot0_1.role.transform.position = slot4_1

		GraphicsInterface.Instance:SetSelectedTransparency(slot0_1.role.transform:GetChild(0).gameObject, pg.island_set.delegate_role_transparency.key_value_int / 100, true)
	end)
end

slot0_0.UnLoadDelegatePreviewRole = function(slot0)
	if slot0.role then
		GraphicsInterface.Instance:SetSelectedTransparency(slot0.role.transform:GetChild(0).gameObject, 0, false)
		slot0:GetPoolMgr():ReturnCharacter(slot0.modelData.model, slot0.modelData.animator, slot0.role)

		slot0.modelData = nil
		slot0.role = nil
	end
end

slot0_0.UpdatePositionAndRotation = function(slot0, slot1, slot2, slot3)
	slot1.transform.rotation = slot3
	slot1.transform.position = slot2
end

slot0_0.SelectSlotEffectShow = function(slot0_1, slot1_1, slot2, slot3_1, slot4_1)
	local slot5, slot6, slot7
	slot5 = slot1_1 == slot2
	slot0_1.effectIsShow[slot1_1] = slot5

	if not slot5 then
		slot6 = slot0_1.effectDic[slot1_1]

		if slot6 then
			setActive(slot6, true)
			slot0_1:UpdatePositionAndRotation(slot6, slot3_1, slot4_1)

			return
		end

		slot7 = slot0_1:GetPoolMgr()

		slot7:GetDelegateEffect(slot0_1.effectPath, function (slot0)
			if slot0_1.effectIsShow[slot1_1] then
				return
			end

			setParent(slot0, slot0_1:GetView().root)

			slot0_1.effectDic[slot1_1] = slot0

			slot0_1:UpdatePositionAndRotation(slot0, slot3_1, slot4_1)
		end)
	else
		if slot0_1.effectDic[slot1_1] then
			setActive(slot0_1.effectDic[slot1_1], false)
		end

		if slot0_1.selectEffect then
			slot0_1:UpdatePositionAndRotation(slot0_1.selectEffect, slot3_1, slot4_1)

			return
		end

		slot6 = slot0_1:GetPoolMgr()

		slot6:GetDelegateEffect(slot0_1.selectEffectPath, function (slot0)
			if not slot0_1.effectIsShow[slot1_1] then
				return
			end

			setParent(slot0, slot0_1:GetView().root)

			slot0_1.selectEffect = slot0

			slot0_1:UpdatePositionAndRotation(slot0, slot3_1, slot4_1)
		end)
	end
end

slot0_0.RecycleAllSlotEffct = function(slot0)
	for slot4, slot5 in pairs(slot0.effectIsShow) do
		slot0.effectIsShow[slot4] = false
	end

	slot0.effectIsShow = {}

	for slot4, slot5 in pairs(slot0.effectDic) do
		if not IsNil(slot5) then
			slot0:GetPoolMgr():ReturnDelegateEffect(slot0.effectPath, slot5)
		end
	end

	slot0.effectDic = {}

	if not IsNil(slot0.selectEffect) then
		slot0:GetPoolMgr():ReturnDelegateEffect(slot0.selectEffect, slot0.selectEffect)
	end

	slot0.selectEffect = nil
end

slot0_0.OnDestroy = function(slot0)
	slot0:RecycleAllSlotEffct()
end

return slot0_0

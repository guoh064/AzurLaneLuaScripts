local slot0_0
slot0_0 = class("IslandBaseHudView", import(".IslandBaseOpView"))

slot0_0.OnInit = function(slot0, slot1)
	slot0._go = slot1
	slot0._tf = slot1.transform
	slot0.parent = slot0._tf:Find("parent")
	slot0.unitHudRoot = slot0._tf:Find("parent/unitHud")
	slot0.unitHudDic = {}
	slot0.views = {}

	slot0:SubViewInit()
end

slot0_0.GetUIParent = function(slot0, slot1)
	return slot0:GetView().hudContainer
end

slot0_0.GetSubView = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.views) do
		if isa(slot6, slot1) then
			return slot6
		end
	end

	return nil
end

slot0_0.OnUpdate = function(slot0)
	for slot4, slot5 in ipairs(slot0.views) do
		slot5:Update()
	end
end

slot0_0.OnLateUpdate = function(slot0)
	local slot7, slot8, slot9
	for slot4, slot5 in pairs(slot0.unitHudDic) do
		slot6 = slot0:UnitKey2unitData(slot4)
		slot7 = slot0:GetView():GetUnitModuleWithType(slot6.type, slot6.id)
		slot8 = slot7 and slot7._go
		slot8 = slot8 or nil

		if slot7 and not IsNil(slot8) then
			slot9 = slot8.transform.position + slot0:GetHeadOffset() * slot8.transform.rotation
			slot10 = IslandCalcUtil.IsInViewport(slot9)

			setActive(slot5, slot10)

			if slot10 then
				slot0:UpdateTplPosition(slot8, slot5, slot9)
			end
		end
	end
end

slot0_0.UpdateTplPosition = function(slot0, slot1, slot2, slot3)
	slot2.transform.localPosition = IslandCalcUtil.WorldPosition2LocalPosition(slot0.parent, slot3)
end

slot0_0.GetUnitHudRoot = function(slot0, slot1)
	local slot2
	slot2 = slot0.unitHudDic[slot1.key]

	if IsNil(slot2) then
		slot2 = Object.Instantiate(slot0.unitHudRoot, slot0.parent)
		slot2.name = slot1.key

		setActive(slot2, true)

		slot0.unitHudDic[slot1.key] = slot2
	end

	return slot2.transform
end

slot0_0.GenUnitData = function(slot0, slot1, slot2)
	return {
		id = slot1,
		type = slot2,
		key = slot2 .. "_" .. slot1
	}
end

slot0_0.UnitKey2unitData = function(slot0, slot1)
	slot2 = string.split(slot1, "_")

	return {
		id = tonumber(slot2[2]),
		type = tonumber(slot2[1])
	}
end

slot0_0.OnDispose = function(slot0)
	slot0_0.super.OnDispose(slot0)

	for slot4, slot5 in pairs(slot0.unitHudDic) do
		Object.Destroy(slot5.gameObject)
	end

	slot0.unitHudDic = nil
end

slot0_0.SubViewInit = function(slot0)
end

slot0_0.GetHeadOffset = function(slot0)
	assert(false, "overwrite me!!!!")
end

return slot0_0

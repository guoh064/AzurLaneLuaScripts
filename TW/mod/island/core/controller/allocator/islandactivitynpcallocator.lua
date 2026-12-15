local slot0_0
slot0_0 = class("IslandActivityNpcAllocator", import(".IslandComparableAllocator"))

slot0_0.Ctor = function(slot0, slot1)
	slot0.npcList = slot1:GetIsland():GetActivityNpcAgency():GetNpcObjects()

	slot0_0.super.Ctor(slot0, slot1)
end

slot0_0.AddNpc = function(slot0, slot1)
	if not table.contains(slot0.npcList, slot1) then
		table.insert(slot0.npcList, slot1)
	end
end

slot0_0.DelNpc = function(slot0, slot1)
	if table.contains(slot0.npcList, slot1) then
		table.removebyvalue(slot0.npcList, slot1)
	end
end

slot0_0.OnInitFlags = function(slot0)
	for slot4, slot5 in ipairs(slot0.controller.sceneData.activityUnits) do
		slot0.flags[slot5.id] = slot0:IsVisible(slot5.id)
	end
end

slot0_0.IsVisible = function(slot0, slot1)
	local slot2, slot3, slot4, slot5
	if not table.contains(slot0.npcList, slot1) then
		return false
	end

	slot2 = pg.island_world_objects[slot1]

	if not slot2 then
		return false
	end

	slot3 = slot2.param.activity and slot2.param.activity[1]
	slot3 = slot3 or 0

	if slot3 <= 0 then
		return false
	end

	slot4 = getProxy(ActivityProxy)
	slot5 = slot4
	slot4 = slot4.RawGetActivityById(slot5, slot3)

	return slot4 and not slot4:isEnd()
end

slot0_0.OnCompareSample = function(slot0, slot1, slot2)
	local slot8, slot9, slot10
	for slot6, slot7 in pairs(slot1) do
		slot8 = slot7
		slot9 = slot2[slot6]

		if slot8 ~= nil and slot9 ~= nil and slot8 ~= slot9 then
			if slot8 == true and slot9 == false then
				slot0:RemoveUnit(IslandConst.UNIT_LIST_OBJ, slot6)
			elseif slot8 == false and slot9 == true then
				slot10 = slot0:GetUnitData(slot6)

				if slot10 then
					slot0:GenUnit(slot10)
				end
			end
		end
	end
end

slot0_0.GetUnitData = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.controller.sceneData.activityUnits) do
		if slot6.id == slot1 then
			return slot6
		end
	end

	return nil
end

return slot0_0

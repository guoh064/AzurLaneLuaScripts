local slot0_0
slot0_0 = class("ManualSignActivity", import("model.vo.Activity"))
slot0_0.OP_SIGN = 1
slot0_0.OP_GET_AWARD = 2
slot0_0.STATE_EMPTY = 0
slot0_0.STATE_CAN_GET = 1
slot0_0.STATE_GOT = 2

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.dataConfig = pg.activity_event_sign[slot0.id]
end

slot0_0.GetSignedList = function(slot0)
	return slot0.data1_list
end

slot0_0.GetIndexByToday = function(slot0)
	return slot0:getDayIndex()
end

slot0_0.GetTotalDayCnt = function(slot0)
	return #slot0:GetDropList()
end

slot0_0.GetDropList = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in ipairs(slot0.dataConfig.drop_display) do
		table.insert(slot1, {
			type = slot6[1],
			id = slot6[2],
			count = slot6[3]
		})
	end

	return slot1
end

slot0_0.TodayIsSigned = function(slot0)
	return table.contains(slot0:GetSignedList(), slot0:GetIndexByToday())
end

slot0_0.Signed = function(slot0)
	local slot1
	slot1 = slot0:GetIndexByToday()

	if not table.contains(slot0.data1_list, slot1) then
		slot0.data1 = slot0.data1 + 1

		table.insert(slot0.data1_list, slot1)
	end
end

slot0_0.GetSignedDayCnt = function(slot0)
	return #slot0.data1_list
end

slot0_0.CanGetAward = function(slot0)
	return slot0:GetGetAwardCnt() < slot0:GetSignedDayCnt()
end

slot0_0.AnyAwardCanGet = function(slot0)
	return #slot0:GetCanGetAwardIndexList() > 0
end

slot0_0.GetCanGetAwardIndexList = function(slot0)
	local slot1, slot2, slot3, slot5, slot6
	if not slot0:CanGetAward() then
		return {}
	end

	slot1 = slot0:GetGetAwardCnt()
	slot2 = math.max(slot0:GetSignedDayCnt() - slot1, 0)

	if slot2 <= 0 then
		return {}
	end

	table.sort(slot0.data2_list)

	slot3 = slot1 == 0 and 0 or slot0.data2_list[slot1]
	slot5 = math.min(slot3 + slot2, slot0:GetTotalDayCnt())
	slot6 = {}

	for slot10 = slot3 + 1, slot5 do
		table.insert(slot6, slot10)
	end

	return slot6
end

slot0_0.GetAwardState = function(slot0, slot1)
	if table.contains(slot0:GetCanGetAwardIndexList(), slot1) then
		return slot0_0.STATE_CAN_GET
	elseif table.contains(slot0.data2_list, slot1) then
		return slot0_0.STATE_GOT
	else
		return slot0_0.STATE_EMPTY
	end
end

slot0_0.GetGetAwardCnt = function(slot0)
	return #slot0.data2_list
end

slot0_0.GetAllAwards = function(slot0)
	for slot5, slot6 in ipairs(slot0:GetCanGetAwardIndexList()) do
		slot0:GetIndexAward(slot6)
	end
end

slot0_0.GetIndexAward = function(slot0, slot1)
	if not table.contains(slot0.data2_list, slot1) then
		slot0.data2 = slot0.data2 + 1

		table.insert(slot0.data2_list, slot1)
	end
end

slot0_0.IsManualSignActAndAnyAwardCanGet = function(slot0)
	local slot1
	slot1 = getProxy(ActivityProxy):getActivityById(slot0)

	if not slot1 or slot1:isEnd() then
		return false
	end

	if not isa(slot1, ManualSignActivity) then
		return false
	end

	return slot1:AnyAwardCanGet()
end

return slot0_0

local slot0_0
slot0_0 = class("SingleEventActivity", import("model.vo.Activity"))

slot0_0.Ctor = function(slot0, slot1)
	local slot7
	slot0_0.super.Ctor(slot0, slot1)

	slot0.eventData = {}

	for slot5, slot6 in ipairs(slot0:GetAllEventIds()) do
		slot7 = SingleEvent.New({
			id = slot6
		})

		if slot7:IsMain() then
			slot0.eventData[slot6] = slot7
		end
	end

	for slot5, slot6 in ipairs(slot0:GetDailyEventIds()) do
		slot7 = SingleEvent.New({
			id = slot6
		})

		if slot7:IsDaily() then
			slot0.eventData[slot6] = slot7
		end
	end
end

slot0_0.GetEventById = function(slot0, slot1)
	return slot0.eventData[slot1]
end

slot0_0.GetAllEventIds = function(slot0)
	return slot0:getConfig("config_data")
end

slot0_0.GetFinishMainIds = function(slot0)
	return slot0.data1_list
end

slot0_0.AddFinishMainId = function(slot0, slot1)
	if not table.contains(slot0:GetFinishMainIds(), slot1) then
		table.insert(slot0:GetFinishMainIds(), slot1)
	end
end

slot0_0.IsFinish = function(slot0, slot1)
	local slot2
	slot2 = slot0:GetEventById(slot1)

	if slot2:IsMain() then
		return table.contains(slot0:GetFinishMainIds(), slot1)
	end

	if slot2:IsDaily() then
		return table.contains(slot0:GetDailyEventIds(), slot1) and not table.contains(slot0:GetUnFinishDailyIds(), slot1)
	end

	return false
end

slot0_0.IsFinishAllMain = function(slot0)
	for slot4, slot5 in pairs(slot0.eventData) do
		if slot5:IsMain() and not slot0:IsFinish(slot5.id) then
			return false
		end
	end

	return true
end

slot0_0.CheckDailyEventRequest = function(slot0)
	return #slot0:GetDailyEventIds() == 0
end

slot0_0.SetDailyEventIds = function(slot0, slot1)
	local slot7
	for slot5, slot6 in pairs(slot0.eventData) do
		if slot6:IsDaily() then
			slot0.eventData[slot5] = nil
		end
	end

	slot0.data2_list = {}
	slot0.data3_list = {}

	for slot5, slot6 in ipairs(slot1) do
		table.insert(slot0.data2_list, slot6)
		table.insert(slot0.data3_list, slot6)

		slot7 = SingleEvent.New({
			id = slot6
		})

		if slot7:IsDaily() then
			slot0.eventData[slot6] = slot7
		end
	end
end

slot0_0.GetDailyEventIds = function(slot0)
	return slot0.data2_list
end

slot0_0.GetUnFinishDailyIds = function(slot0)
	return slot0.data3_list
end

slot0_0.RemoveFinishDailyId = function(slot0, slot1)
	if table.contains(slot0:GetUnFinishDailyIds(), slot1) then
		table.removebyvalue(slot0:GetUnFinishDailyIds(), slot1)
	end
end

slot0_0.CheckTrigger = function(slot0, slot1)
	local slot2
	if not slot0.eventData[slot1] then
		return false
	end

	if slot0:IsFinish(slot1) then
		return false
	end

	slot2 = slot0.eventData[slot1]:GetPreEventId()

	return slot2 == 0 or slot0:IsFinish(slot2)
end

slot0_0.AddFinishEvent = function(slot0, slot1)
	local slot2
	slot2 = slot0:GetEventById(slot1)

	if slot2:IsMain() then
		slot0:AddFinishMainId(slot1)
	end

	if slot2:IsDaily() then
		slot0:RemoveFinishDailyId(slot1)
	end
end

slot0_0.GetUnlockMapAreas = function(slot0)
	local slot1_1
	slot1_1 = {}

	underscore.each(slot0:GetFinishMainIds(), function (slot0)
		local slot1
		slot1 = pg.activity_single_event[slot0].map_options

		if slot1 == "" then
			return
		end

		slot1 = tonumber(slot1)

		if not table.contains(slot1_1, slot1) then
			table.insert(slot1_1, slot1)
		end
	end)

	return slot1_1
end

slot0_0.GetLastShowConfig = function(slot0)
	local slot1, slot6
	slot1 = slot0:GetFinishMainIds()

	if #slot1 == 0 then
		return {}
	end

	table.sort(slot1)

	for slot5 = #slot1 - 1, 1, -1 do
		slot6 = pg.activity_single_event[slot1[slot5]].options

		if #slot6 > 0 then
			return slot6
		end
	end

	return pg.activity_single_event[slot1[1]].options
end

slot0_0.GetShowConfig = function(slot0)
	local slot1, slot6
	slot1 = slot0:GetFinishMainIds()

	if #slot1 == 0 then
		return {}
	end

	table.sort(slot1)

	for slot5 = #slot1, 1, -1 do
		slot6 = pg.activity_single_event[slot1[slot5]].options

		if #slot6 > 0 then
			return slot6
		end
	end

	return pg.activity_single_event[slot1[1]].options
end

slot0_0.IsShowMapAnim = function(slot0, slot1)
	local slot3, slot4, slot5, slot6_1
	if not slot0:GetEventById(slot1):IsMain() then
		return false
	end

	slot3 = slot0:GetFinishMainIds()
	slot4 = slot0:GetUnlockMapAreas()
	slot5 = {}
	slot6_1 = {}

	for slot10 = 1, #slot3 - 1 do
		table.insert(slot5, slot3[slot10])
	end

	underscore.each(slot5, function (slot0)
		local slot1
		slot1 = pg.activity_single_event[slot0].map_options

		if slot1 == "" then
			return
		end

		slot1 = tonumber(slot1)

		if not table.contains(slot6_1, slot1) then
			table.insert(slot6_1, slot1)
		end
	end)

	return #slot4 ~= #slot6_1
end

return slot0_0

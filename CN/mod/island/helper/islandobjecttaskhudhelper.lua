local slot0_0
slot0_0 = class("IslandObjectTaskHudHelper")
slot0_0.TYPE_NORMAL = 0
slot0_0.TYPE_ACCEPT = 1
slot0_0.TYPE_TARGET = 2
slot0_0.TYPE_SUBMIT = 3

slot0_0.BuildData = function(slot0)
	local slot6, slot7, slot8
	slot0_0.objectAcceptData = {}
	slot0_0.objectTargetData = {}
	slot0_0.objectSubmitData = {}

	for slot4, slot5 in ipairs(slot0) do
		slot6, slot7, slot8 = slot0_0.GetLinkObjectsByTaskId(slot5)

		if slot6 then
			if not slot0_0.objectAcceptData[slot6] then
				slot0_0.objectAcceptData[slot6] = {}
			end

			table.insert(slot0_0.objectAcceptData[slot6], slot5)
		end

		if slot7 then
			if not slot0_0.objectSubmitData[slot7] then
				slot0_0.objectSubmitData[slot7] = {}
			end

			table.insert(slot0_0.objectSubmitData[slot7], slot5)
		end

		for slot12, slot13 in pairs(slot8) do
			if not slot0_0.objectTargetData[slot12] then
				slot0_0.objectTargetData[slot12] = {}
			end

			table.insert(slot0_0.objectTargetData[slot12], slot13)
		end
	end
end

slot0_0.GetLinkObjectsByTaskId = function(slot0)
	local slot1, slot4, slot11
	slot1 = pg.island_task[slot0]
	slot2, slot3 = nil
	slot4 = {}

	if slot1.trigger_type == 1 and slot1.trigger_data ~= 0 then
		slot2 = slot1.trigger_data
	end

	if slot1.complete_type == 1 and slot1.complete_data ~= 0 then
		slot3 = slot1.complete_data
	end

	for slot8, slot9 in ipairs(slot1.target_id) do
		slot11 = tonumber(pg.island_task_target[slot9].tips)

		if slot11 then
			slot4[slot11] = {
				slot0,
				slot9
			}
		end
	end

	return slot2, slot3, slot4
end

slot0_0.CheckSubmit = function(slot0)
	local slot1
	slot1 = slot0_0.objectSubmitData[slot0]

	if slot1 and #slot1 > 0 then
		local slot2_1
		slot2_1 = getProxy(IslandProxy)
		slot2_1 = slot2_1:GetIsland()
		slot2_1 = slot2_1:GetTaskAgency()

		return slot0_0.GetFirstPriorityId(underscore.select(slot1, function (slot0)
			local slot1, slot2
			slot1 = slot2_1
			slot2 = slot1
			slot1 = slot1.GetTask(slot2, slot0)

			return slot1 and slot1:IsFinish()
		end))
	end

	return nil
end

slot0_0.CheckAccept = function(slot0)
	local slot1
	slot1 = slot0_0.objectAcceptData[slot0]

	if slot1 and #slot1 > 0 then
		local slot2_1
		slot2_1 = getProxy(IslandProxy)
		slot2_1 = slot2_1:GetIsland()
		slot2_1 = slot2_1:GetTaskAgency()

		return slot0_0.GetFirstPriorityId(underscore.select(slot1, function (slot0)
			local slot1, slot2
			slot1 = slot2_1
			slot2 = slot1
			slot1 = slot1.GetFutureTask(slot2, slot0)

			return slot1 and slot1:IsUnlock()
		end))
	end

	return nil
end

slot0_0.CheckTarget = function(slot0)
	local slot1
	slot1 = slot0_0.objectTargetData[slot0]

	if slot1 and #slot1 > 0 then
		local slot2_1
		slot2_1 = getProxy(IslandProxy)
		slot2_1 = slot2_1:GetIsland()
		slot2_1 = slot2_1:GetTaskAgency()

		return slot0_0.GetFirstPriorityId(underscore.map(underscore.select(slot1, function (slot0)
			local slot1, slot2
			slot1 = slot2_1
			slot2 = slot1
			slot1 = slot1.GetTask(slot2, slot0[1])

			return slot1 and not slot1:GetTargetById(slot0[2]):IsFinish()
		end), function (slot0)
			return slot0[1]
		end))
	end

	return nil
end

slot0_0.GetFirstPriorityId = function(slot0)
	table.sort(slot0, CompareFuncs({
		function (slot0)
			return IslandTaskType.GetHudPriority(IslandTaskType.Type2ShowType[pg.island_task[slot0].type])
		end,
		function (slot0)
			return slot0
		end
	}))

	return slot0[1]
end

slot0_0.GetObjectTaskHud = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot0_0.CheckSubmit(slot0)

	if slot1 then
		return slot0_0.TYPE_SUBMIT, slot1
	end

	slot2 = slot0_0.CheckAccept(slot0)

	if slot2 then
		return slot0_0.TYPE_ACCEPT, slot2
	end

	slot3 = slot0_0.CheckTarget(slot0)

	if slot3 then
		return slot0_0.TYPE_TARGET, slot3
	end

	return slot0_0.TYPE_NORMAL, nil
end

slot0_0.GetHudDislayInfoByTaskId = function(slot0)
	local slot1_1
	slot1_1 = IslandTaskType.Type2ShowType[pg.island_task[slot0].type]

	return switch(slot1_1, {
		[IslandTaskType.SHOW_MAIN] = function ()
			return "hud_main", "39befe"
		end,
		[IslandTaskType.SHOW_BRANCH] = function ()
			return "hud_branch", "e67ad5"
		end,
		[IslandTaskType.SHOW_DAILY] = function ()
			return "hud_dayly", "b4a0e6"
		end,
		[IslandTaskType.SHOW_WEEKLY] = function ()
			return "hud_weekly", "7ed38f"
		end,
		[IslandTaskType.SHOW_ACTIVITY] = function ()
			return "hud_activity", "eed073"
		end
	}, function ()
		assert(false, "not exist task showType: " .. slot1_1)
	end)
end

slot0_0.TaskProcessToHudIcon = {
	[slot0_0.TYPE_ACCEPT] = "icon_accept",
	[slot0_0.TYPE_TARGET] = "icon_inprocess",
	[slot0_0.TYPE_SUBMIT] = "icon_inprocess"
}

return slot0_0

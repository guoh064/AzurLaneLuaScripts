slot0 = class("SkirmishProxy", import(".NetProxy"))

slot0.register = function(slot0)
	slot0.data = {}

	slot0:BuildSkirmishData()
end

slot0.SkirmishMap = 1250022

slot0.BuildSkirmishData = function(slot0)
	local slot1
	slot1 = SkirmishVO.bindConfigTable()

	for slot5, slot6 in pairs(slot1.all) do
		table.insert(slot0.data, SkirmishVO.New(slot1[slot6].id))
	end
end

slot0.TryFetchNewTask = function(slot0)
	local slot2
	slot2 = getProxy(ActivityProxy):getActivityById(ActivityConst.ACTIVITY_ID_US_SKIRMISH_RE)

	if slot2 and not slot2:isEnd() then
		return updateActivityTaskStatus(slot2)
	end
end

slot0.UpdateSkirmishProgress = function(slot0)
	local slot3, slot5, slot6, slot11, slot13
	slot1 = getProxy(TaskProxy)
	slot3 = slot0.data
	slot5 = math.min(getProxy(ActivityProxy):getActivityById(ActivityConst.ACTIVITY_ID_US_SKIRMISH_RE):getDayIndex(), #slot3)
	slot6 = false

	for slot10 = #slot3, 1, -1 do
		slot11 = slot3[slot10]
		slot13 = slot1:getTaskVO(slot11:getConfig("task_id"))
		slot14 = nil

		if slot5 < slot10 then
			slot14 = SkirmishVO.StateInactive
		elseif slot13 then
			if slot13:isReceive() then
				slot14 = SkirmishVO.StateClear
				slot6 = slot6 or slot10 <= slot5
			elseif not slot13:isFinish() then
				slot14 = SkirmishVO.StateWorking
				slot6 = true
			else
				slot14 = SkirmishVO.StateWorking
				slot6 = true
			end
		else
			slot14 = (not slot6 or SkirmishVO.StateClear) and SkirmishVO.StateActive
		end

		slot11:SetState(slot14)
	end
end

return slot0

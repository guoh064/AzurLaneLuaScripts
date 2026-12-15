local slot0_0
slot0_0 = class("ActivityPermanentProxy", import(".NetProxy"))
slot0_0.TYPE_NORMAL_ACTIVITY = 1
slot0_0.TYPE_REMASTER_ACTIVITY = 2
slot0_0.ACTIVITY_GROUP_RANGES = {
	[slot0_0.TYPE_NORMAL_ACTIVITY] = {
		max = 1999,
		min = 1
	},
	[slot0_0.TYPE_REMASTER_ACTIVITY] = {
		max = 2999,
		min = 2000
	}
}

slot0_0.register = function(slot0_1)
	slot0_1:on(11210, function (slot0)
		slot0_1.finishActivity = {}
		slot0_1.doingActivities = {}
		slot0_1.activityProgressList = {}

		underscore.each(slot0.permanent_activity, function (slot0)
			slot0_1.finishActivity[slot0] = true
		end)

		if type(slot0.permanent_now) == "number" then
			table.insert(slot0_1.doingActivities, slot0.permanent_now)
		else
			for slot4, slot5 in ipairs(slot0.permanent_now) do
				table.insert(slot0_1.doingActivities, slot5)
			end
		end

		_.each(slot0.progress, function (slot0)
			slot0_1.activityProgressList[slot0.key] = slot0.value
		end)
	end)
end

slot0_0.UpdateActivityProgress = function(slot0, slot1, slot2)
	if not slot0.activityProgressList then
		return
	end

	slot0.activityProgressList[slot1] = slot2
end

slot0_0.GetActivityProgress = function(slot0, slot1)
	return slot0.activityProgressList[slot1] or 0
end

slot0_0.startSelectActivity = function(slot0, slot1)
	local slot2
	slot2 = slot0:GetActivityTypeById(slot1)

	for slot6 = #slot0.doingActivities, 1, -1 do
		if slot0.doingActivities[slot6] == slot1 or slot2 and slot0:GetActivityTypeById(slot0.doingActivities[slot6]) == slot2 then
			table.remove(slot0.doingActivities, slot6)
		end
	end

	table.insert(slot0.doingActivities, slot1)
end

slot0_0.StopNowActivity = function(slot0, slot1)
	if table.contains(slot0.doingActivities, slot1) then
		table.removebyvalue(slot0.doingActivities, slot1)
	end
end

slot0_0.finishNowActivity = function(slot0, slot1)
	slot0.finishActivity[slot1] = true

	slot0:StopNowActivity(slot1)
end

slot0_0.isActivityFinish = function(slot0, slot1)
	return slot0.finishActivity[slot1]
end

slot0_0.IsActivityGroupByType = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0_0.ACTIVITY_GROUP_RANGES[slot2]

	return slot3 and slot3.min <= slot1 and slot1 <= slot3.max
end

slot0_0.GetActivityTypeById = function(slot0, slot1)
	local slot2
	slot2 = pg.activity_task_permanent[slot1]

	if not slot2 then
		return nil
	end

	for slot6, slot7 in pairs(slot0_0.ACTIVITY_GROUP_RANGES) do
		if slot0:IsActivityGroupByType(slot2.activity_group, slot6) then
			return slot6
		end
	end

	return nil
end

slot0_0.IsActivityIdByType = function(slot0, slot1, slot2)
	return slot0:GetActivityTypeById(slot1) == slot2
end

slot0_0.IsNormalActivityId = function(slot0, slot1)
	return slot0:IsActivityIdByType(slot1, slot0_0.TYPE_NORMAL_ACTIVITY)
end

slot0_0.getActivityIdsByType = function(slot0_1, slot1_1)
	slot1_1 = slot1_1 or slot0_0.TYPE_NORMAL_ACTIVITY

	return _.select(pg.activity_task_permanent.all, function (slot0)
		return slot0_1:IsActivityIdByType(slot0, slot1_1)
	end)
end

slot0_0.getDoingActivityId = function(slot0, slot1, slot2)
	local slot3, slot4
	slot1 = slot1 or slot0_0.TYPE_NORMAL_ACTIVITY
	slot3 = ipairs
	slot4 = slot0.doingActivities or {}

	for slot6, slot7 in slot3(slot4) do
		if (not slot2 or slot2 == slot7) and slot0:IsActivityIdByType(slot7, slot1) then
			return slot7
		end
	end

	return nil
end

slot0_0.getDoingActivityById = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0:getDoingActivityId(slot1, slot2)

	return slot3 and getProxy(ActivityProxy):getActivityById(slot3) or nil
end

slot0_0.getDoingActivity = function(slot0, slot1)
	if #slot0.doingActivities == 0 then
		return nil
	end

	return slot0:getDoingActivityById(slot1)
end

return slot0_0

slot0 = class("MainSubActBtn", import(".MainBaseActivityBtn"))

slot0.GetEventName = function(slot0)
	return "event_sub_act"
end

slot0.GetActivity = function(slot0)
	local slot2
	if slot0.config and slot0.config.time and slot0.config.time[1] == "default" then
		slot2 = getProxy(ActivityProxy):getActivityById(slot0.config.time[2])

		if slot2 and not slot2:isEnd() then
			return slot2
		end
	end

	return nil
end

slot0.GetActivityID = function(slot0)
	local slot1, slot2
	slot2 = slot0
	slot1 = slot0.GetActivity(slot2)

	return slot1 and slot1.id
end

slot0.OnInit = function(slot0)
	setActive(slot0.tipTr, slot0:IsShowTip())
end

slot0.IsShowTip = function(slot0)
	local slot4, slot1_1
	slot1_1 = slot0:GetActivity()
	slot4 = slot1_1:getConfig("type")

	return switch(slot4, {
		[ActivityConst.ACTIVITY_TYPE_TOWN2] = function ()
			return LiquorFloorMapScene.ShouldShowTaskTip()
		end
	}, function ()
		return slot1_1:readyToAchieve()
	end)
end

return slot0

slot0 = class("MainCommonActDelegationBtn", import(".MainBaseSpcailActBtn"))

slot0.GetEventName = function(slot0)
	return "event_old_act"
end

slot0.GetContainer = function(slot0)
	return slot0.root.parent:Find("eventPanel")
end

slot0.GetLinkConfig = function(slot0_1)
	local slot4, slot2_1
	slot2_1 = pg.activity_link_button
	slot4 = _.select(slot2_1.get_id_list_by_name[slot0_1:GetEventName()] or {}, function (slot0)
		local slot1
		slot1 = slot2_1[slot0].time

		if type(slot1) == "table" and slot1[1] and slot1[1] == "default" then
			return slot0_1:InActTime(slot1[2])
		else
			return pg.TimeMgr.GetInstance():inTime(slot1)
		end
	end)

	if #slot4 > 0 then
		table.sort(slot4, CompareFuncs({
			function (slot0)
				return slot2_1[slot0].order
			end
		}))

		return slot2_1[slot4[1]]
	end
end

slot0.InActTime = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot1 or slot0:GetActivityID()

	if slot2 then
		slot3 = getProxy(ActivityProxy)
		slot4 = slot3
		slot3 = slot3.getActivityById(slot4, slot2)

		return slot3 and not slot3:isEnd()
	end

	return false
end

slot0.InShowTime = function(slot0)
	local slot1
	slot1 = slot0:GetLinkConfig()

	if slot1 ~= nil then
		slot0.config = slot1

		return true
	else
		return false
	end
end

slot0.GetUIName = function(slot0)
	return "MainCommonActDelegationBtn"
end

slot0.OnClick = function(slot0)
	MainBaseActivityBtn.Skip(slot0, slot0.config)
end

slot0.OnInit = function(slot0)
	slot0.tipTr = slot0._tf:Find("tip")

	setActive(slot0.tipTr, slot0:IsShowTip())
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

slot0.emit = function(slot0, ...)
	slot0.event:emit(...)
end

slot0.OnRegister = function(slot0)
end

slot0.OnClear = function(slot0)
end

return slot0

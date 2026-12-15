local slot0_0, slot1_0
slot0_0 = class("MainEducateCharPainting", import(".MainMeshImagePainting"))
slot1_0 = nil

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot1, slot2)

	slot1_0 = pg.AssistantInfo
end

slot0_0.OnLoad = function(slot0_1, slot1_1)
	seriesAsync({
		function (slot0)
			slot0_0.super.OnLoad(slot0_1, slot0)
		end
	}, function ()
		slot0_1:InitTellTimeService()
		slot1_1()
	end)
end

slot0_0.OnFirstTimeTriggerEvent = function(slot0_1)
	local slot1, slot5, slot6, slot2_1, slot3_1, slot4_1
	slot1 = pg.TimeMgr.GetInstance()
	slot2_1, slot3_1, slot4_1 = ChineseCalendar.GetCurrYearMonthDay(slot1:GetServerTime())

	slot5 = function(slot0)
		slot0_1:DisplayWord(slot0)
		getProxy(SettingsProxy):RecordTipDay(slot2_1, slot3_1, slot4_1)
	end

	slot6 = function()
		return getProxy(SettingsProxy):IsTipDay(slot2_1, slot3_1, slot4_1)
	end

	if ChineseCalendar.IsNewYear(slot2_1, slot3_1, slot4_1) and not slot6() then
		slot5(EducateCharWordHelper.WORD_KEY_NEWYEAR)
	elseif ChineseCalendar.IsLunarNewYear(slot2_1, slot3_1, slot4_1) and not slot6() then
		slot5(EducateCharWordHelper.WORD_KEY_LUNARNEWYEAR)
	elseif ChineseCalendar.IsValentineDay(slot2_1, slot3_1, slot4_1) and not slot6() then
		slot5(EducateCharWordHelper.WORD_KEY_VALENTINE)
	elseif ChineseCalendar.IsMidAutumnFestival(slot2_1, slot3_1, slot4_1) and not slot6() then
		slot5(EducateCharWordHelper.WORD_KEY_MIDAUTUMNFESTIVAL)
	elseif ChineseCalendar.AllHallowsDay(slot2_1, slot3_1, slot4_1) and not slot6() then
		slot5(EducateCharWordHelper.WORD_KEY_ALLHALLOWSDAY)
	elseif ChineseCalendar.IsChristmas(slot2_1, slot3_1, slot4_1) and not slot6() then
		slot5(EducateCharWordHelper.WORD_KEY_CHRISTMAS)
	elseif not getProxy(PlayerProxy):getFlag("tb_activity") and slot0_1:ExistImportantActivity() then
		getProxy(PlayerProxy):setFlag("tb_activity", true)
		slot0_1:DisplayWord(EducateCharWordHelper.WORD_KEY_ACT)
	elseif getProxy(PlayerProxy):getFlag("change_tb") then
		getProxy(PlayerProxy):setFlag("change_tb", nil)
		slot0_1:DisplayWord(EducateCharWordHelper.WORD_KEY_CHANGE_TB)
	else
		slot0_0.super.OnFirstTimeTriggerEvent(slot0_1)
	end
end

slot0_0.ExistImportantActivity = function(slot0)
	local slot2_1
	slot2_1 = getProxy(ActivityProxy)

	return _.any(pg.gameset.secretary_special_ship_event_type.description, function (slot0)
		local slot1, slot2
		slot1 = slot2_1
		slot2 = slot1
		slot1 = slot1.getActivityByType(slot2, slot0)

		return slot1 and not slot1:isEnd()
	end)
end

slot0_0.InitTellTimeService = function(slot0)
	local slot1, slot2, slot3
	slot0:RemoveTellTimeTimer()

	slot1 = GetNextHour(1)
	slot2 = pg.TimeMgr.GetInstance():GetServerTime()
	slot3 = slot1 - slot2

	if slot3 >= 86400 then
		slot0:TriggerTellTime(slot2)
	else
		slot0:AddTellTimeTimer(slot1, slot3)
	end
end

slot0_0.AddTellTimeTimer = function(slot0_1, slot1_1, slot2)
	slot0_1.tellTimeTimer = Timer.New(function ()
		if slot0_1.chatting then
			slot0_1.waitForCharEnd = slot1_1

			return
		end

		slot0_1:DisplayTellTimeWord(slot1_1)
		slot0_1:RemoveTellTimeTimer()
	end, slot2, 1)

	slot0_1.tellTimeTimer:Start()
end

slot0_0.RemoveTellTimeTimer = function(slot0)
	if slot0.tellTimeTimer then
		slot0.tellTimeTimer:Stop()

		slot0.tellTimeTimer = nil
	end
end

slot0_0.DisplayTellTimeWord = function(slot0, slot1)
	slot0:DisplayWord(EducateCharWordHelper.WORD_KEY_TELL_TIME .. tonumber(string.split(pg.TimeMgr.GetInstance():STimeDescC(slot1, "%Y:%m:%d:%H:%M:%S"), ":")[4]))
end

slot0_0.TriggerPersonalTask = function(slot0)
	if slot0.isFoldState then
		return
	end

	slot0:TriggerInterActionTask()
end

slot0_0.OnLongPress = function(slot0)
end

slot0_0.OnDisplayWorld = function(slot0, slot1)
	local slot2
	slot2 = EducateCharWordHelper.GetExpression(slot0.ship.educateCharId, slot1)

	if slot2 and slot2 ~= "" then
		ShipExpressionHelper.UpdateExpression(findTF(slot0.container, "fitter"):GetChild(0), slot0.paintingName, slot2)
	else
		ShipExpressionHelper.UpdateExpression(findTF(slot0.container, "fitter"):GetChild(0), slot0.paintingName, "")
	end
end

slot0_0.OnDisplayWordEnd = function(slot0_1)
	slot0_1:RemoveDelayTellTimeTimer()

	if slot0_1.waitForCharEnd then
		slot0_1.delayTellTimeTimer = Timer.New(function ()
			slot0_1:DisplayTellTimeWord(slot0_1.waitForCharEnd)
			slot0_1:RemoveDelayTellTimeTimer()
			slot0_0.super.OnDisplayWordEnd(slot0_1)
		end, math.random(1, 3), 1)

		slot0_1.delayTellTimeTimer:Start()

		slot0_1.waitForCharEnd = nil
	else
		slot0_0.super.OnDisplayWordEnd(slot0_1)
	end
end

slot0_0.RemoveDelayTellTimeTimer = function(slot0)
	if slot0.delayTellTimeTimer then
		slot0.delayTellTimeTimer:Stop()

		slot0.delayTellTimeTimer = nil
	end
end

slot0_0.GetWordAndCv = function(slot0, slot1, slot2)
	slot3, slot4, slot5 = EducateCharWordHelper.GetWordAndCV(slot1.educateCharId, slot2)

	return slot3, slot4, slot5
end

slot0_0.PlayCV = function(slot0, slot1, slot2, slot3, slot4)
	local slot5
	slot5 = EducateCharWordHelper.RawGetCVKey(slot0.ship.educateCharId)

	if not slot5 or slot5 == "" then
		slot4()

		return
	end

	slot0.cvLoader:Load(slot5, slot3, 0, slot4)
end

slot0_0.CollectIdleEvents = function(slot0, slot1)
	local slot2
	slot2 = {}

	if getProxy(EventProxy):hasFinishState() and slot1 ~= "event_complete" then
		table.insert(slot2, "event_complete")
	else
		if getProxy(TaskProxy):getCanReceiveCount() > 0 and slot1 ~= "mission_complete" then
			table.insert(slot2, "mission_complete")
		end

		if getProxy(MailProxy):GetUnreadCount() > 0 and slot1 ~= "mail" then
			table.insert(slot2, "mail")
		end

		if #slot2 == 0 then
			slot2 = slot0:FilterExistEvents(slot1_0.GetShipMainEvents(slot0.ship:getSkinId(), -1))

			if getProxy(TaskProxy):getNotFinishCount() and getProxy(TaskProxy):getNotFinishCount() > 0 and slot1 ~= "mission" then
				table.insert(slot2, "mission")
			end
		end
	end

	return slot2
end

slot0_0.FilterExistEvents = function(slot0, slot1)
	local slot2, slot8
	slot2 = {}

	for slot6, slot7 in pairs(slot1) do
		slot8 = pg.AssistantInfo.GetAssistantEvents(slot7)

		if slot8 and slot8.dialog and EducateCharWordHelper.ExistWord(slot0.ship.educateCharId, slot8.dialog) then
			table.insert(slot2, slot7)
		end
	end

	return slot2
end

slot0_0.CollectTouchEvents = function(slot0)
	return slot0:FilterExistEvents(slot1_0.GetShipTouchEvents(slot0.ship:getSkinId(), slot0.ship:getCVIntimacy()))
end

slot0_0.EnableOrDisableMove = function(slot0, slot1)
	slot0_0.super.EnableOrDisableMove(slot0, slot1)

	if slot1 then
		slot0.waitForCharEnd = nil

		slot0:RemoveTellTimeTimer()
		slot0:RemoveDelayTellTimeTimer()
	else
		slot0:InitTellTimeService()
	end
end

slot0_0.OnPause = function(slot0)
	slot0_0.super.OnPause(slot0)

	slot0.waitForCharEnd = nil

	slot0:RemoveTellTimeTimer()
	slot0:RemoveDelayTellTimeTimer()
end

slot0_0.OnResume = function(slot0)
	slot0_0.super.OnResume(slot0)
	slot0:RemoveTellTimeTimer()
	slot0:RemoveDelayTellTimeTimer()
	slot0:InitTellTimeService()
end

slot0_0.OnUnload = function(slot0)
	slot0_0.super.OnUnload(slot0)

	slot0.waitForCharEnd = nil

	slot0:RemoveTellTimeTimer()
	slot0:RemoveDelayTellTimeTimer()
end

slot0_0.Dispose = function(slot0)
	slot0_0.super.Dispose(slot0)

	slot0.waitForCharEnd = nil

	slot0:RemoveTellTimeTimer()
	slot0:RemoveDelayTellTimeTimer()
end

return slot0_0

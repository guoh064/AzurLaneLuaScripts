local slot0_0, slot1_0, slot2_0
slot0_0 = class("EducateSchedulePerformLayer", import(".base.EducateBaseUI"))
slot1_0 = {
	"FFFFFF",
	"79D3FE",
	"818183"
}
slot2_0 = {
	"39BFFF",
	"39BFFF",
	"2D2E2F"
}

slot0_0.getUIName = function(slot0)
	return "EducateSchedulePerformUI"
end

slot0_0.init = function(slot0)
	slot0:initData()
	slot0:findUI()
end

slot0_0.initData = function(slot0_1)
	local slot1
	slot1 = getProxy(EducateProxy)
	slot1 = slot1:GetCharData()
	slot0_1.planCnt = slot1:GetNextWeekPlanCnt()
	slot0_1.curDay = 1
	slot0_1.curIndex = 1
	slot0_1.events = slot0_1.contextData.events
	slot0_1.drops = {}
	slot0_1.isSkip = slot0_1.contextData.skip
	slot0_1.isSkipEvent = slot0_1.contextData.skipEvent

	underscore.each(slot0_1.contextData.plan_results, function (slot0)
		if not slot0_1.drops[slot0.day] then
			slot0_1.drops[slot0.day] = {}
		end

		slot0_1.drops[slot0.day][slot0.index] = {
			plan_drops = slot0.plan_drops,
			event_drops = slot0.event_drops,
			spec_event_drops = slot0.spec_event_drops
		}
	end)

	slot0_1.showGrids = slot0_1.contextData.gridData
	slot0_1.showEventIds = {}

	underscore.each(slot0_1.events, function (slot0)
		if not slot0_1.showEventIds[slot0.day] then
			slot0_1.showEventIds[slot0.day] = {}
		end

		slot0_1.showEventIds[slot0.day][slot0.index] = slot0.value[1].event_id
	end)
end

slot0_0.findUI = function(slot0)
	slot0.windowsTF = slot0._tf:Find("anim_root/window")
	slot0.leftTF = slot0.windowsTF:Find("left")

	setText(slot0.leftTF:Find("title/Text"), i18n("child_plan_perform_title"))

	slot0.dayUIList = UIItemList.New(slot0.leftTF:Find("content"), slot0.leftTF:Find("content/day_tpl"))
	slot0.rightTF = slot0.windowsTF:Find("right")
	slot0.planNameTF = slot0.rightTF:Find("name")
end

slot0_0.didEnter = function(slot0_1)
	local slot1
	slot0_1:OverlayPanel(slot0_1._tf, {
		groupDelta = 1
	})

	slot1 = pg.PerformMgr.GetInstance()

	slot1:SetParamForUI(slot0_1.__cname)
	slot0_1:initDayList()
	slot0_1:playWeek(function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end)
end

slot0_0.initDayList = function(slot0_1)
	slot0_1.dayUIList:make(function (slot0, slot1, slot2)
		local slot3, slot4, slot5, slot6, slot7, slot12
		if slot0 == UIItemList.EventInit then
			slot3 = slot1 + 1
			slot2.name = slot3
			slot7 = slot3

			setText(slot2:Find("Text"), EducateHelper.GetWeekStrByNumber(slot7))

			for slot7 = 1, 3 do
				setActive(slot2:Find("phase" .. slot7), slot7 == slot0_1.planCnt)
			end
		elseif slot0 == UIItemList.EventUpdate then
			slot3 = slot1 + 1

			setActive(slot2:Find("selected"), slot0_1.curDay == slot3)

			slot4 = slot2:Find("Text")
			slot5 = "FFFFFF"
			slot6 = "FFFFFF"

			if slot3 < slot0_1.curDay then
				slot5 = slot1_0[1]
				slot6 = slot2_0[1]
			elseif slot0_1.curDay == slot3 then
				slot5 = slot1_0[2]
				slot6 = slot2_0[3]
			else
				slot5 = slot1_0[3]
				slot6 = slot2_0[3]
			end

			setTextColor(slot4, Color.NewHex(slot5))

			slot7 = slot2:Find("phase" .. slot0_1.planCnt)

			for slot11 = 1, slot7.childCount do
				slot12 = slot6

				if slot0_1.curDay == slot3 and slot11 <= slot0_1.curIndex then
					slot12 = slot2_0[2]
				end

				setImageColor(slot7:GetChild(slot11 - 1), Color.NewHex(slot12))
			end
		end
	end)
	slot0_1:updateLeft()
end

slot0_0.updateLeft = function(slot0)
	slot0.dayUIList:align(6)
end

slot0_0.playWeek = function(slot0_1, slot1_1)
	local slot2, slot3
	slot0_1.curDay = 1
	slot0_1.curIndex = 1

	slot0_1:emit(EducateSchedulePerformMediator.WEEKDAY_UPDATE, slot0_1.curDay)

	slot2 = {}

	for slot6_1 = 1, 6 do
		for slot10_1 = 1, 3 do
			local slot11_1, slot12_1
			slot11_1 = slot0_1.drops[slot6_1][slot10_1]
			slot11_1 = slot11_1 or {}
			slot12_1 = slot0_1.showEventIds[slot6_1]

			if slot12_1 then
				slot12_1 = slot0_1.showEventIds[slot6_1][slot10_1]
				slot12_1 = slot12_1 and slot0_1.showEventIds[slot6_1][slot10_1] ~= 0
			end

			if slot0_1.showGrids[slot6_1] and slot0_1.showGrids[slot6_1][slot10_1] then
				local slot13_1
				slot13_1 = slot0_1.showGrids[slot6_1][slot10_1]

				table.insert(slot2, function (slot0)
					local slot1, slot2
					slot0_1.curDay = slot6_1
					slot0_1.curIndex = slot10_1

					slot0_1:emit(EducateSchedulePerformMediator.WEEKDAY_UPDATE, slot0_1.curDay)
					slot0_1:updateLeft()
					setText(slot0_1.planNameTF, slot13_1:GetName())

					slot1 = slot13_1:IsPlan() and slot11_1.plan_drops or slot11_1.spec_event_drops
					slot2 = not slot13_1:IsPlan() or slot12_1

					if slot0_1.isSkip then
						if slot2 and not slot0_1.isSkipEvent then
							pg.PerformMgr.GetInstance():PlayGroupNoHide(slot13_1:GetPerformance(), slot0, slot1 or {})
						else
							slot0()
						end
					elseif not slot13_1:IsPlan() and slot0_1.isSkipEvent then
						slot0()
					else
						pg.PerformMgr.GetInstance():PlayGroupNoHide(slot13_1:GetPerformance(), slot0, slot1 or {})
					end
				end)
			end

			if slot12_1 and not slot0_1.isSkipEvent then
				local slot13_1_1
				slot13_1_1 = slot0_1.showEventIds[slot6_1][slot10_1]

				table.insert(slot2, function (slot0)
					pg.PerformMgr.GetInstance():PlayGroupNoHide(pg.child_event[slot13_1_1].performance, slot0, slot11_1.event_drops or {})
				end)
			end
		end
	end

	slot3 = pg.PerformMgr.GetInstance()

	slot3:Show()
	seriesAsync(slot2, function ()
		local slot0
		slot0 = pg.PerformMgr.GetInstance()

		slot0:Hide()
		onNextTick(function ()
			if slot1_1 then
				slot1_1()
			end
		end)
	end)
end

slot0_0.onBackPressed = function(slot0)
end

slot0_0.willExit = function(slot0)
	slot0:UnOverlayPanel(slot0._tf)
	pg.PerformMgr.GetInstance():SetParamForUI("Default")

	if slot0.contextData.onExit then
		slot0.contextData.onExit()
	end
end

return slot0_0

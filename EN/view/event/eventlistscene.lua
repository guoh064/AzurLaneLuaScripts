local slot0_0, slot1_0, slot2_0
EventConst = require("view/event/EventConst")
EventListItem = require("view/event/EventListItem")
EventDetailPanel = require("view/event/EventDetailPanel")
slot0_0 = class("EventListScene", import("..base.BaseUI"))
slot1_0 = {
	{
		0,
		1,
		3,
		4,
		6
	},
	{
		2,
		5
	}
}

slot0_0.getUIName = function(slot0)
	return "EventUI"
end

slot0_0.getResource = function(slot0)
	local slot3, slot4, slot5, slot11, slot12, slot16, slot1_1, slot2_1
	slot1_1 = {
		"weaponframes",
		"shiptype",
		"ui/iconcolorful"
	}

	slot2_1 = function(slot0)
		if noEmptyStr(slot0) and not table.contains(slot1_1, slot0) then
			table.insert(slot1_1, slot0)
		end
	end

	slot3 = function(slot0)
		local slot1
		if not slot0 or not slot0.type or not slot0.id then
			return
		end

		slot1 = Drop.Create({
			slot0.type,
			slot0.id,
			slot0.nums or slot0.count or 1
		})

		slot2_1(slot1:getIcon())
		slot2_1(slot1:getDefaultIcon())
	end

	slot4 = getProxy(EventProxy):getEventList() or {}
	slot5 = getProxy(BayProxy)

	for slot9, slot10 in ipairs(slot4) do
		slot2_1("eventtype/" .. slot10.template.icon)

		slot11 = ipairs
		slot12 = slot10.template.drop_display or {}

		for slot14, slot15 in slot11(slot12) do
			slot3(slot15)
		end

		slot3(slot10.template.special_drop)

		slot11 = ipairs
		slot12 = slot10.shipIds or {}

		for slot14, slot15 in slot11(slot12) do
			slot16 = slot5:RawGetShipById(slot15)

			if slot16 then
				slot2_1("SquareIcon/" .. slot16:getPainting())
			end
		end
	end

	return table.insertto(slot1_1, slot0_0.super.getResource(slot0))
end

slot0_0.init = function(slot0_1)
	slot0_1.dispatch = function(...)
		slot0_1:emit(...)
	end

	slot0_1.blurPanel = slot0_1._tf:Find("blur_panel")
	slot0_1.lay = slot0_1.blurPanel:Find("adapt/left_length")
	slot0_1.topPanel = slot0_1._tf:Find("blur_panel/adapt/top").gameObject
	slot0_1.btnBack = slot0_1._tf:Find("blur_panel/adapt/top/back_btn").gameObject
	slot0_1.topLeft = slot0_1._tf:Find("blur_panel/adapt/top/topLeftBg$")
	slot0_1.topLeftBg = slot0_1._tf:Find("blur_panel/adapt/top/topLeftBg$").gameObject
	slot0_1.labelShipNums = slot0_1._tf:Find("blur_panel/adapt/top/topLeftBg$/labelShipNums$"):GetComponent("Text")
	slot0_1.mask = slot0_1._tf:Find("mask$"):GetComponent("Image")
	slot0_1.scrollItem = EventListItem.New(slot0_1._tf:Find("blur_panel/scrollItem").gameObject, slot0_1.dispatch)

	slot0_1.scrollItem.go:SetActive(false)

	slot0_1.detailPanel = EventDetailPanel.New(slot0_1._tf:Find("detailPanel").gameObject, slot0_1.dispatch)

	slot0_1.detailPanel.go:SetActive(false)

	slot0_1.scrollRectObj = slot0_1._tf:Find("scrollRect$")
	slot0_1.scrollRect = slot0_1.scrollRectObj:GetComponent("LScrollRect")

	slot0_1.scrollRect.onInitItem = function(slot0)
		slot0_1:onInitItem(slot0)
	end

	slot0_1.scrollRect.onUpdateItem = function(slot0, slot1)
		slot0_1:onUpdateItem(slot0, slot1)
	end

	slot0_1.scrollRect.onReturnItem = function(slot0, slot1)
		slot0_1:onReturnItem(slot0, slot1)
	end

	slot0_1.scrollItems = {}
	slot0_1.selectedItem = nil
	slot0_1.rawLayouts = {}

	setImageAlpha(slot0_1.mask, 0)

	slot0_1.scrollRect.decelerationRate = 0.07
	slot0_1.listEmptyTF = slot0_1._tf:Find("empty")

	setActive(slot0_1.listEmptyTF, false)

	slot0_1.listEmptyTxt = slot0_1.listEmptyTF:Find("Text")

	setText(slot0_1.listEmptyTxt, i18n("list_empty_tip_eventui"))
end

slot2_0 = {
	"daily",
	"urgency"
}

slot0_0.didEnter = function(slot0_1)
	local slot2, slot3, slot5, slot7, slot4_1
	onButton(slot0_1, slot0_1.btnBack, function ()
		if slot0_1.selectedItem then
			slot0_1:easeOut(function ()
				slot0_1:emit(slot0_0.ON_BACK)
			end)
		else
			slot0_1:emit(slot0_0.ON_BACK)
		end
	end, SFX_CANCEL)
	setActive(slot0_1._tf:Find("stamp"), getProxy(TaskProxy):mingshiTouchFlagEnabled())

	if LOCK_CLICK_MINGSHI then
		setActive(slot0_1._tf:Find("stamp"), false)
	end

	slot3 = slot0_1._tf

	slot4_1 = function()
		getProxy(TaskProxy):dealMingshiTouchFlag(9)
	end

	slot5 = SFX_CONFIRM

	onButton(slot0_1, slot3:Find("stamp"), slot4_1, slot5)

	slot0_1.toggles = {}
	slot0_1.toggleIndex = -1

	for slot4_1, slot5 in ipairs(slot2_0) do
		slot7 = slot0_1.lay
		slot0_1.toggles[slot4_1] = slot7:Find("frame/scroll_rect/tagRoot/" .. slot5 .. "_btn")

		onToggle(slot0_1, slot0_1.toggles[slot4_1], function (slot0)
			local slot1, slot2, slot4, slot9
			slot1 = slot0_1.toggleIndex == -1

			if slot0 and slot0_1.toggleIndex ~= slot4_1 then
				slot0_1.toggleIndex = slot4_1

				if slot0_1.selectedItem then
					pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.blurPanel, slot0_1._tf)

					slot2 = slot0_1.scrollRect.content
					slot4 = 1000000

					for slot8 = 0, slot2.childCount - 1 do
						slot9 = slot2:GetChild(slot8)

						if slot9 == slot0_1.selectedItem.tr then
							slot4 = slot8
						elseif slot4 < slot8 then
							slot9:GetComponent(typeof(LayoutElement)).ignoreLayout = slot0_1.rawLayouts[slot9] or false
						end
					end

					slot0_1.rawLayouts = {}

					slot0_1.mask.gameObject:SetActive(false)
					slot0_1.scrollItem.go:SetActive(false)
					slot0_1.detailPanel.go:SetActive(false)

					slot0_1.scrollRect.enabled = true
					slot0_1.selectedItem = nil
					slot0_1.contextData.selectedEventId = nil
				end

				slot0_1.contextData.index = slot4_1

				slot0_1:Flush(not slot1)
			end
		end)
	end

	triggerToggle(slot0_1.toggles[slot0_1.contextData.index or 1], true)

	slot2 = function()
		if slot0_1.scrollItem.event:GetState() == EventInfo.StateFinish then
			slot0_1.dispatch(EventConst.EVENT_FINISH, slot0_1.scrollItem.event)
		else
			slot0_1:easeOut()
		end
	end

	onButton(slot0_1, slot0_1.scrollItem.bgNormal, slot2, SFX_PANEL)
	onButton(slot0_1, slot0_1.scrollItem.bgEmergence, slot2, SFX_PANEL)
	onButton(slot0_1, slot0_1.mask.gameObject, function ()
		slot0_1:easeOut()
	end, SFX_CANCEL)
	slot0_1:ctimer()
	slot0_1:updateBtnTip()
end

slot0_0.onBackPressed = function(slot0)
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)
	triggerButton(slot0.btnBack)
end

slot0_0.setEventList = function(slot0, slot1)
	slot0.eventList = slot1
end

slot0_0.updateAll = function(slot0_1)
	local slot1, slot2
	if slot0_1.selectedItem then
		slot1 = underscore.detect(slot0_1.eventList, function (slot0)
			return slot0.id == slot0_1.selectedItem.event.id
		end)

		if slot1 then
			slot2 = getProxy(EventProxy)
			slot0_1.labelShipNums.text = slot2.maxFleetNums - slot2:countBusyFleetNums() .. "/" .. slot2.maxFleetNums

			slot0_1.scrollItem:Update(slot0_1.selectedItem.index, slot1)
			slot0_1.detailPanel:Update(slot0_1.selectedItem.index, slot1)
		else
			slot0_1:easeOut()
		end

		slot0_1.invalide = true
	else
		slot0_1:Flush()
	end

	slot0_1:updateBtnTip()
end

slot0_0.Flush = function(slot0_1, slot1)
	local slot2, slot3
	slot1 = false
	slot2 = getProxy(EventProxy)

	if slot2:checkZeroHourEvent() then
		slot0_1.dispatch(EventConst.EVENT_FLUSH_ALL)

		return
	elseif slot2_0[slot0_1.contextData.index] == "urgency" and slot2:checkNightEvent() then
		slot0_1.dispatch(EventConst.EVENT_FLUSH_ALL)

		return
	end

	if not slot1 then
		slot0_1.labelShipNums.text = slot2.maxFleetNums - slot2:countBusyFleetNums() .. "/" .. slot2.maxFleetNums

		if slot0_1.contextData.selectedEventId and not slot0_1.restoringDetail then
			slot0_1.restoringDetail = true
			slot3 = pg.UIMgr.GetInstance()

			slot3:LoadingOn()
			seriesAsync({
				function (slot0)
					if slot0_1.scrollRect.isStart then
						slot0()
					else
						slot0_1.scrollRect.onStart = slot0
					end
				end,
				function (slot0)
					local slot1, slot2
					slot1 = slot0_1.contextData.selectedEventId
					slot2 = 1

					for slot6, slot7 in ipairs(slot0_1.filterEventList) do
						if slot7.id == slot1 then
							slot2 = slot6

							break
						end
					end

					slot0_1.scrollRect:ScrollTo(slot0_1.scrollRect:HeadIndexToValue(slot2 - 1))

					for slot7, slot8 in pairs(slot0_1.scrollItems) do
						if slot8.event and slot8.event.id == slot1 then
							slot0_1.selectedItem = slot8

							slot0_1:showDetail()

							break
						end
					end

					slot0()
				end
			}, function ()
				slot0_1.restoringDetail = false

				pg.UIMgr.GetInstance():LoadingOff()
			end)
		end
	end

	slot0_1:filter()
	slot0_1.scrollRect:SetTotalCount(#slot0_1.filterEventList, slot1 and 0 or slot0_1.scrollRect.value)
	setActive(slot0_1.listEmptyTF, #slot0_1.filterEventList <= 0)
end

slot0_0.filter = function(slot0)
	local slot1
	slot0.filterEventList = {}
	slot1 = slot1_0[slot0.contextData.index]

	for slot5, slot6 in ipairs(slot0.eventList) do
		for slot10, slot11 in ipairs(slot1) do
			if slot6.template.type == slot11 then
				table.insert(slot0.filterEventList, slot6)

				break
			end
		end
	end

	table.sort(slot0.filterEventList, CompareFuncs({
		function (slot0)
			return slot0:IsActivityType() and 0 or 1
		end,
		function (slot0)
			return -slot0:GetState()
		end,
		function (slot0)
			return slot0.template.type == 3 and 0 or 1
		end,
		function (slot0)
			return slot0.overTime == 0 and 0 or 1
		end,
		function (slot0)
			return slot0.id
		end
	}))
end

slot0_0.onInitItem = function(slot0_1, slot1)
	local slot3, slot2_1
	slot2_1 = EventListItem.New(slot1, slot0_1.dispatch)

	slot3 = function()
		if slot2_1.event:GetState() == EventInfo.StateFinish then
			slot0_1.dispatch(EventConst.EVENT_FINISH, slot2_1.event)
		else
			slot0_1:easeIn(slot2_1)
		end
	end

	onButton(slot0_1, slot2_1.bgNormal, slot3, SFX_PANEL)
	onButton(slot0_1, slot2_1.bgEmergence, slot3, SFX_PANEL)

	slot0_1.scrollItems[slot1] = slot2_1
end

slot0_0.onUpdateItem = function(slot0, slot1, slot2)
	local slot3, slot4
	GetComponent(tf(slot2), "CanvasGroup").alpha = 1
	slot3 = slot0.scrollItems[slot2]

	if not slot3 then
		slot0:onInitItem(slot2)

		slot3 = slot0.scrollItems[slot2]
	end

	slot4 = slot0.filterEventList[slot1 + 1]

	if slot4 then
		slot3:Update(slot1, slot4)
		slot3:UpdateTime()
	end
end

slot0_0.onReturnItem = function(slot0, slot1, slot2)
	if slot0.scrollItems and slot0.scrollItems[slot2] then
		slot0.scrollItems[slot2]:Clear()
	end
end

slot0_0.easeIn = function(slot0_1, slot1)
	if not slot0_1.easing then
		slot0_1.easing = true
		slot0_1.selectedItem = slot1

		slot0_1:setOpEnabled(false)
		slot0_1:easeInDetail(function ()
			pg.UIMgr.GetInstance():BlurPanel(slot0_1.blurPanel)

			slot0_1.easing = false

			slot0_1:setOpEnabled(true)
		end)
	end
end

slot0_0.easeOut = function(slot0_1, slot1_1)
	if not slot0_1.easing then
		slot0_1.easing = true

		slot0_1:setOpEnabled(false)
		slot0_1:easeOutDetail(function ()
			pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.blurPanel, slot0_1._tf)

			slot0_1.easing = false
			slot0_1.selectedItem = nil
			slot0_1.contextData.selectedEventId = nil

			slot0_1:setOpEnabled(true)

			if slot0_1.invalide then
				slot0_1.invalide = false

				slot0_1:Flush()
			end

			if slot1_1 then
				slot1_1()
			end
		end)
	end
end

slot0_0.easeInDetail = function(slot0_1, slot1_1)
	local slot9, slot10, slot3_1, slot4_1, slot5_1, slot6_1
	slot3_1 = 0.3
	slot4_1 = slot0_1.mask.gameObject

	slot4_1:SetActive(true)

	slot0_1.scrollRect.enabled = false
	slot4_1 = slot0_1.scrollRect.transform
	slot5_1 = slot0_1.scrollRect.content
	slot6_1 = slot4_1.rect.yMax
	slot9 = slot0_1.scrollRect
	slot10 = LeanTween.value(slot5_1.gameObject, slot0_1.scrollRect.value, slot9:HeadIndexToValue(slot0_1.selectedItem.index), 0.3 * math.abs(slot6_1 - slot5_1.localPosition.y - slot0_1.selectedItem.tr.localPosition.y) / slot4_1.rect.height)
	slot10 = slot10:setEase(LeanTweenType.easeInOutCirc)
	slot10 = slot10:setOnUpdate(System.Action_float(function (slot0)
		slot0_1.scrollRect:SetNormalizedPosition(slot0, 1)
	end))

	slot10:setOnComplete(System.Action(function ()
		local slot0, slot1, slot2, slot4, slot5, slot9, slot10, slot11
		slot0 = slot0_1.scrollItem.tr.localPosition
		slot0.y = slot6_1 + slot4_1.localPosition.y
		slot0_1.scrollItem.tr.localPosition = slot0

		slot0_1.scrollItem.go:SetActive(true)
		slot0_1.scrollItem:Update(slot0_1.selectedItem.index, slot0_1.selectedItem.event)
		slot0_1.scrollItem:UpdateTime()

		slot1 = -347
		slot2 = slot0_1.detailPanel.tr

		slot2:SetParent(slot0_1.scrollItem.tr:Find("maskDetail"), true)

		slot2.localPosition = Vector3.zero

		slot0_1.detailPanel.go:SetActive(true)
		slot0_1.detailPanel:Update(slot0_1.selectedItem.index, slot0_1.selectedItem.event)

		slot0_1.contextData.selectedEventId = slot0_1.selectedItem.event.id
		slot9 = true

		shiftPanel(slot0_1.detailPanel.go, nil, -155, slot3_1, 0, slot9):setEase(LeanTweenType.easeInOutCirc):setOnComplete(System.Action(slot1_1))

		slot4 = 100000
		slot5 = {}

		for slot9 = 0, slot5_1.childCount - 1 do
			slot10 = slot5_1:GetChild(slot9)

			if slot10 == slot0_1.selectedItem.tr then
				slot4 = slot9
			elseif slot4 < slot9 then
				table.insert(slot5, slot10)
			end
		end

		slot0_1.rawLayouts = {}

		for slot9, slot10 in ipairs(slot5) do
			slot11 = slot10:GetComponent(typeof(LayoutElement))
			slot0_1.rawLayouts[slot10] = slot11.ignoreLayout
			slot11.ignoreLayout = true

			shiftPanel(slot10, nil, slot10.localPosition.y + slot1, slot3_1, 0, true):setEase(LeanTweenType.easeInOutCirc)
		end
	end))
end

slot0_0.easeOutDetail = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot6, slot8, slot12, slot7_1
	slot2 = 0.2
	slot3 = 268
	slot4 = slot0_1.scrollRect.content
	slot6 = 100000
	slot7_1 = {}

	for slot11 = 0, slot4.childCount - 1 do
		slot12 = slot4:GetChild(slot11)

		if slot12 == slot0_1.selectedItem.tr then
			slot6 = slot11
		elseif slot6 < slot11 then
			table.insert(slot7_1, slot12)
		end
	end

	for slot11, slot12 in ipairs(slot7_1) do
		shiftPanel(slot12, nil, slot12.localPosition.y + slot3, slot2, 0, true):setEase(LeanTweenType.easeInOutCirc)
	end

	slot8 = shiftPanel(slot0_1.detailPanel.go, nil, 129, slot2, 0, true)
	slot8 = slot8:setEase(LeanTweenType.easeInOutCirc)

	slot8:setOnComplete(System.Action(function ()
		for slot3, slot4 in ipairs(slot7_1) do
			slot4:GetComponent(typeof(LayoutElement)).ignoreLayout = slot0_1.rawLayouts[slot4] or false
		end

		slot0_1.rawLayouts = {}

		slot0_1.mask.gameObject:SetActive(false)
		slot0_1.scrollItem.go:SetActive(false)
		slot0_1.detailPanel.go:SetActive(false)

		slot0_1.scrollRect.enabled = true

		slot1_1()
	end))
end

slot0_0.showDetail = function(slot0)
	local slot2, slot12, slot13
	slot0.scrollRect.enabled = false

	slot0.mask.gameObject:SetActive(true)

	slot1 = slot0.scrollRect.transform
	slot2 = slot0.scrollRect.content
	slot3 = slot0.scrollItem.tr.localPosition
	slot3.y = slot1.rect.yMax + slot1.localPosition.y
	slot0.scrollItem.tr.localPosition = slot3

	slot0.scrollItem.go:SetActive(true)
	slot0.scrollItem:Update(slot0.selectedItem.index, slot0.selectedItem.event)
	slot0.scrollItem:UpdateTime()

	slot4 = -347
	slot5 = slot0.detailPanel.tr

	slot5:SetParent(slot0.scrollItem.tr:Find("maskDetail"), true)

	slot5.anchoredPosition = Vector3.New(-1, -155, 0)

	slot0.detailPanel.go:SetActive(true)
	slot0.detailPanel:Update(slot0.selectedItem.index, slot0.selectedItem.event)

	slot0.contextData.selectedEventId = slot0.selectedItem.event.id
	slot7 = 100000
	slot0.rawLayouts = {}

	for slot11 = 0, slot2.childCount - 1 do
		slot12 = slot2:GetChild(slot11)
		slot13 = slot12:GetComponent(typeof(LayoutElement))

		if slot13.ignoreLayout or not slot12.gameObject.activeSelf then
			slot0.rawLayouts[slot12] = slot13.ignoreLayout
		elseif slot12 == slot0.selectedItem.tr then
			slot7 = slot11
		elseif slot7 < slot11 then
			slot0.rawLayouts[slot12] = slot13.ignoreLayout
			slot13.ignoreLayout = true
			slot12.localPosition = slot12.localPosition + Vector3.New(-1, slot4, 0)
		end
	end

	pg.UIMgr.GetInstance():BlurPanel(slot0.blurPanel)
end

slot0_0.ctimer = function(slot0_1)
	slot0_1.timer = Timer.New(function ()
		local slot0, slot1, slot2, slot8
		if slot0_1.selectedItem then
			slot0_1.scrollItem:UpdateTime()
		end

		slot0 = pg.TimeMgr.GetInstance()
		slot1 = slot0:GetServerTime()

		if slot0:STimeDescS(slot1, "%Y/%m/%d") ~= slot0:STimeDescS(slot1 - 1, "%Y/%m/%d") then
			slot0_1.dispatch(EventConst.EVENT_FLUSH_ALL)

			return
		end

		slot2 = false

		for slot6, slot7 in pairs(slot0_1.scrollItems) do
			if slot7.go.name ~= "-1" then
				slot7:UpdateTime()

				slot8 = slot7.event:GetCountDownTime()

				if slot8 and slot8 < 0 then
					slot2 = true
				end
			end
		end

		if slot2 then
			slot0_1.dispatch(EventConst.EVENT_LIST_UPDATE)
		end
	end, 1, -1, true)

	slot0_1.timer:Start()
end

slot0_0.ktimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.setOpEnabled = function(slot0, slot1_1)
	_.each(slot0.toggles, function (slot0)
		setToggleEnabled(slot0, slot1_1)
	end)
	setButtonEnabled(slot0.btnBack, slot1_1)
end

slot0_0.updateBtnTip = function(slot0)
	local slot1
	slot1 = {
		false,
		getProxy(EventProxy):checkNightEvent()
	}

	for slot5, slot6 in ipairs(slot0.eventList) do
		if slot6:GetState() == EventInfo.StateFinish then
			slot1[slot6.template.type] = true
		end
	end

	for slot5, slot6 in ipairs(slot0.toggles) do
		setActive(findTF(slot6, "tip"), slot1[slot5])
	end
end

slot0_0.willExit = function(slot0)
	if slot0.tweens then
		cancelTweens(slot0.tweens)
	end

	slot4 = slot0._tf

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.blurPanel, slot4)
	slot0:ktimer()

	for slot4, slot5 in pairs(slot0.scrollItems) do
		slot5:Clear()
	end

	slot0.scrollItem:Clear()
	slot0.detailPanel:Clear()
end

return slot0_0

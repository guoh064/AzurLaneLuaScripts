local slot0_0
slot0_0 = class("PlayerSummaryInfoScene", import("...base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "PlayerSummaryUI"
end

slot0_0.setActivity = function(slot0, slot1)
	slot0.activityVO = slot1
end

slot0_0.setPlayer = function(slot0, slot1)
	slot0.palyerVO = slot1
end

slot0_0.setSummaryInfo = function(slot0, slot1)
	slot0.summaryInfoVO = slot1
end

slot0_0.init = function(slot0)
	slot0.backBtn = slot0._tf:Find("bg/back_btn")
	slot0.pageContainer = slot0._tf:Find("bg/main/pages")
	slot0.pageFootContainer = slot0._tf:Find("bg/main/page_foot")
end

slot0_0.didEnter = function(slot0_1)
	if slot0_1.summaryInfoVO then
		slot0_1:initSummaryInfo()
	else
		slot0_1:emit(PlayerSummaryInfoMediator.GET_PLAYER_SUMMARY_INFO)
	end

	onButton(slot0_1, slot0_1.backBtn, function ()
		if slot0_1:inAnim() then
			return
		end

		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_CANCEL)
end

slot0_0.inAnim = function(slot0)
	if _.any(slot0.pages or {}, function (slot0)
		return slot0:inAnim()
	end) then
		return true
	end

	return false
end

slot0_0.initSummaryInfo = function(slot0_1)
	slot0_1.loadingPage = SummaryPageLoading.New(slot0_1.pageContainer:Find("loading"))
	slot0_1.pages = {
		SummaryPage1.New(slot0_1.pageContainer:Find("page1")),
		SummaryPage2.New(slot0_1.pageContainer:Find("page2")),
		SummaryPage3.New(slot0_1.pageContainer:Find("page3")),
		SummaryPage4.New(slot0_1.pageContainer:Find("page4")),
		SummaryPage4.New(slot0_1.pageContainer:Find("page4_1")),
		SummaryPage4.New(slot0_1.pageContainer:Find("page4_2")),
		SummaryPage5.New(slot0_1.pageContainer:Find("page5"))
	}

	table.remove(slot0_1.pages, slot0_1.summaryInfoVO.isProPose and 3 or 2):Hide()
	setActive(slot0_1.pageFootContainer, false)
	seriesAsync({
		function (slot0)
			slot0_1.loadingPage:Init(slot0_1.summaryInfoVO)
			slot0()
		end,
		function (slot0)
			slot0_1.loadingPage:Show(slot0)
		end,
		function (slot0)
			slot0_1.loadingPage:Hide(slot0)
		end,
		function (slot0)
			for slot4, slot5 in ipairs(slot0_1.pages) do
				slot5:Init(slot0_1.summaryInfoVO)
			end

			slot0()
		end,
		function (slot0)
			slot0_1:registerFootEvent()
			slot0()
		end,
		function (slot0)
			slot0_1:updatePageFoot(1)
			slot0()
		end,
		function (slot0)
			slot0_1:registerDrag()
			slot0()
		end
	}, function ()
		setActive(slot0_1.pageFootContainer, true)
	end)
end

slot0_0.registerFootEvent = function(slot0_1)
	local slot5
	slot0_1.footTFs = {}

	for slot4_1 = 1, #slot0_1.pages do
		slot5 = slot0_1.pageFootContainer
		slot5 = slot5:Find("dot_" .. slot4_1)

		table.insert(slot0_1.footTFs, slot5)
		onToggle(slot0_1, slot5, function (slot0)
			if slot0 then
				slot0_1.pages[slot4_1]:Show()

				slot0_1.currPage = slot4_1
			else
				slot0_1.pages[slot0_1.currPage]:Hide()
			end
		end)
	end
end

slot0_0.registerDrag = function(slot0_1)
	local slot3
	slot3 = slot0_1._tf

	slot0_1:addVerticalDrag(slot3:Find("bg"), function ()
		slot0_1:updatePageFoot(slot0_1.currPage + 1)
	end, function ()
		slot0_1:updatePageFoot(slot0_1.currPage - 1)
	end)
end

slot0_0.updatePageFoot = function(slot0, slot1)
	if slot0:inAnim() then
		return
	end

	if not slot0.footTFs[slot1] then
		return
	end

	triggerToggle(slot0.footTFs[slot1], true)
end

slot0_0.addVerticalDrag = function(slot0, slot1, slot2_1, slot3_1)
	local slot4, slot5_1, slot6_1, slot7_1
	slot4 = GetOrAddComponent(slot1, "EventTriggerListener")
	slot5_1 = nil
	slot6_1 = 0
	slot7_1 = 50

	slot4:AddBeginDragFunc(function ()
		slot6_1 = 0
		slot5_1 = nil
	end)
	slot4:AddDragFunc(function (slot0, slot1)
		local slot2
		slot2 = slot1.position

		if not slot5_1 then
			slot5_1 = slot2
		end

		slot6_1 = slot2.y - slot5_1.y
	end)
	slot4:AddDragEndFunc(function (slot0, slot1)
		if slot6_1 < -slot7_1 then
			if slot3_1 then
				slot3_1()
			end
		elseif slot7_1 < slot6_1 and slot2_1 then
			slot2_1()
		end
	end)
end

slot0_0.willExit = function(slot0)
	for slot4, slot5 in pairs(slot0.pages) do
		slot5:Dispose()
	end

	slot0.pages = nil

	slot0.loadingPage:Dispose()

	slot0.loadingPage = nil
end

return slot0_0

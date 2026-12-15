slot0 = class("PlayerSecondSummaryInfoScene", import("...base.BaseUI"))

slot0.getUIName = function(slot0)
	return "PlayerSecondSummaryUI"
end

slot0.loaderInfo = function(slot0)
	return "summary", AutoLoader
end

slot0.setActivity = function(slot0, slot1)
	slot0.activityVO = slot1
end

slot0.setPlayer = function(slot0, slot1)
	slot0.palyerVO = slot1
end

slot0.setSummaryInfo = function(slot0, slot1)
	slot0.summaryInfoVO = slot1
end

slot0.init = function(slot0)
	slot0.backBtn = slot0._tf:Find("bg/back_btn")
	slot0.pageContainer = slot0._tf:Find("bg/main/pages")
	slot0.pageFootContainer = slot0._tf:Find("bg/main/foots")

	GetOrAddComponent(slot0.pageFootContainer, typeof(CanvasGroup))
	setCanvasGroupAlpha(slot0.pageFootContainer, 0)
end

slot0.didEnter = function(slot0_1)
	if slot0_1.summaryInfoVO then
		slot0_1:initSummaryInfo()
	else
		slot0_1:emit(PlayerSummaryInfoMediator.GET_PLAYER_SUMMARY_INFO)
	end

	onButton(slot0_1, slot0_1.backBtn, function ()
		if slot0_1:inAnim() then
			return
		end

		slot0_1:closeView()
	end, SFX_CANCEL)
end

slot0.inAnim = function(slot0)
	return slot0.inAniming or slot0.currPage and slot0.pages[slot0.currPage]:inAnim()
end

slot0.initSummaryInfo = function(slot0_1)
	local slot1, slot2, slot3, slot5, slot6, slot9
	slot0_1.loadingPage = SecondSummaryPage1.New(slot0_1.pageContainer:Find("page1"))

	slot0_1.loadingPage:Init(slot0_1.summaryInfoVO)

	slot0_1.pages = {}

	slot1 = function(slot0, slot1, slot2)
		local slot3
		setActive(slot0, false)

		slot3 = slot1.New(slot0)

		table.insert(slot0_1.pages, slot3)
		slot3:Init(slot2)
	end

	slot1(slot0_1.pageContainer:Find("page2"), SecondSummaryPage2, slot0_1.summaryInfoVO)
	slot1(slot0_1.pageContainer:Find("page3"), SecondSummaryPage3, slot0_1.summaryInfoVO)
	slot1(slot0_1.pageContainer:Find("page6"), SecondSummaryPage6, slot0_1.summaryInfoVO)

	slot2 = slot0_1.pageContainer:Find("page4")

	setActive(slot2, false)

	slot3 = 0

	if #slot0_1.summaryInfoVO.medalList > 0 then
		slot3 = math.floor((#slot0_1.summaryInfoVO.medalList - 1) / SecondSummaryPage4.PerPageCount) + 1
	end

	for slot7 = 1, slot3 do
		slot9 = cloneTplTo(slot2, slot0_1.pageContainer, "page4_1_" .. slot7)

		slot1(slot9, SecondSummaryPage4, setmetatable({
			pageType = SecondSummaryPage4.PageTypeFurniture,
			samePage = slot7,
			activityVO = slot0_1.activityVO
		}, {
			__index = slot0_1.summaryInfoVO
		}))
	end

	slot3 = 0

	if #slot0_1.summaryInfoVO.iconFrameList > 0 then
		slot3 = math.floor((#slot0_1.summaryInfoVO.iconFrameList - 1) / SecondSummaryPage4.PerPageCount) + 1
	end

	for slot7 = 1, slot3 do
		slot9 = cloneTplTo(slot2, slot0_1.pageContainer, "page4_2_" .. slot7)

		slot1(slot9, SecondSummaryPage4, setmetatable({
			pageType = SecondSummaryPage4.PageTypeIconFrame,
			samePage = slot7,
			activityVO = slot0_1.activityVO
		}, {
			__index = slot0_1.summaryInfoVO
		}))
	end

	slot5 = slot0_1.pageContainer

	slot1(slot5:Find("page5"), SecondSummaryPage5, slot0_1.summaryInfoVO)

	slot6 = slot0_1.pageContainer

	onButton(slot0_1, slot6:Find("page5/share"), function ()
		pg.ShareMgr.GetInstance():Share(pg.ShareMgr.TypeSecondSummary)
	end, SFX_CONFIRM)
	seriesAsync({
		function (slot0)
			slot0_1.inAniming = true

			slot0_1.loadingPage:Show(slot0)
		end,
		function (slot0)
			slot0_1.inAniming = false

			slot0_1.loadingPage:Hide()
			slot0()
		end
	}, function ()
		slot0_1:registerDrag()
		slot0_1:registerFootEvent(1)
	end)
end

slot0.registerFootEvent = function(slot0_1, slot1)
	local slot2
	slot2 = UIItemList.New(slot0_1.pageFootContainer, slot0_1.pageFootContainer:Find("dot"))

	slot2:make(function (slot0, slot1, slot2)
		local slot3_2
		slot3_2 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			onToggle(slot0_1, slot2, function (slot0)
				if slot0 then
					slot0_1.pages[slot3_2]:Show()

					slot0_1.currPage = slot3_2
				else
					slot0_1.pages[slot3_2]:Hide()
				end
			end)
		end
	end)
	slot2:align(#slot0_1.pages)
	setCanvasGroupAlpha(slot0_1.pageFootContainer, 1)
	triggerToggle(slot0_1.pageFootContainer:GetChild(slot1 - 1), true)
end

slot0.registerDrag = function(slot0_1)
	local slot3
	slot3 = slot0_1._tf

	slot0_1:addVerticalDrag(slot3:Find("bg"), function ()
		slot0_1:updatePageFoot(slot0_1.currPage - 1)
	end, function ()
		slot0_1:updatePageFoot(slot0_1.currPage + 1)
	end)
end

slot0.updatePageFoot = function(slot0, slot1)
	if slot0:inAnim() or not slot0.pages[slot1] then
		return
	end

	triggerToggle(slot0.pageFootContainer:GetChild(slot1 - 1), true)
end

slot0.addVerticalDrag = function(slot0, slot1, slot2_1, slot3_1)
	local slot4, slot5_1, slot6_1, slot7_1
	slot4 = GetOrAddComponent(slot1, "EventTriggerListener")
	slot5_1 = nil
	slot6_1 = 0
	slot7_1 = 50

	slot4:AddBeginDragFunc(function (slot0, slot1)
		slot6_1 = 0
		slot5_1 = slot1.position
	end)
	slot4:AddDragFunc(function (slot0, slot1)
		slot6_1 = slot1.position.x - slot5_1.x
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

slot0.willExit = function(slot0)
	for slot4, slot5 in pairs(slot0.pages) do
		slot5:Dispose()
	end

	slot0.pages = nil
	slot0.currPage = nil
end

return slot0

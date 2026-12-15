local slot0_0
slot0_0 = class("CommanderHomeLayer", import("...base.BaseUI"))
slot0_0.DESC_PAGE_OPEN = "CommanderHomeLayer:DESC_PAGE_OPEN"
slot0_0.DESC_PAGE_CLOSE = "CommanderHomeLayer:DESC_PAGE_CLOSE"

slot0_0.getUIName = function(slot0)
	return "CommanderHomeUI"
end

slot0_0.SetHome = function(slot0, slot1)
	slot0.home = slot1
end

slot0_0.OnCatteryUpdate = function(slot0, slot1)
	local slot2
	slot2 = nil

	for slot6, slot7 in pairs(slot0.cards) do
		if slot7.cattery.id == slot1 then
			slot7:Update(slot7.cattery)
		end
	end

	if slot2 and slot0.catteryDescPage:GetLoaded() and slot0.catteryDescPage:isShowing() then
		slot0.catteryDescPage:OnCatteryUpdate(slot2)
	end

	slot0:UpdateMain()
end

slot0_0.OnCatteryStyleUpdate = function(slot0, slot1)
	local slot2
	slot2 = nil

	for slot6, slot7 in pairs(slot0.cards) do
		if slot7.cattery.id == slot1 then
			slot7:UpdateStyle(slot7.cattery)
		end
	end

	if slot2 and slot0.catteryDescPage:GetLoaded() and slot0.catteryDescPage:isShowing() then
		slot0.catteryDescPage:OnCatteryStyleUpdate(slot2)
	end
end

slot0_0.OnCommanderExpChange = function(slot0, slot1)
	local slot7
	for slot5, slot6 in pairs(slot0.cards) do
		slot7 = slot6.cattery

		if slot7:ExistCommander() then
			slot6:Update(slot7)
		end
	end

	if slot0.catteryDescPage:GetLoaded() and slot0.catteryDescPage:isShowing() then
		slot0.catteryDescPage:FlushCatteryInfo()
	end

	slot0.awardDisplayView:ExecuteAction("AddPlan", {
		homeExp = 0,
		commanderExps = slot1,
		awards = {}
	})
end

slot0_0.OnCatteryOPDone = function(slot0)
	slot0:UpdateMain()
end

slot0_0.OnZeroHour = function(slot0)
	slot0:UpdateMain()
end

slot0_0.OnOpAnimtion = function(slot0_1, slot1, slot2, slot3)
	local slot5, slot9
	setActive(slot0_1.opAnim.gameObject, true)

	slot5 = ({
		"clean",
		"feed",
		"play"
	})[slot1]

	if not slot5 then
		slot3()

		return
	end

	if slot0_1.timer then
		slot0_1.timer:Stop()

		slot0_1.timer = nil
	end

	slot9 = 1
	slot0_1.timer = Timer.New(function ()
		slot0_1:CancelOpAnim()
	end, 0.8, slot9)

	slot0_1.timer:Start()
	slot0_1.opAnim:SetTrigger(slot5)

	for slot9, slot10 in pairs(slot0_1.cards) do
		if table.contains(slot2, slot10.cattery.id) then
			floatAni(slot10.char, 20, 0.1, 2)
		end
	end

	slot0_1.callback = slot3
end

slot0_0.CancelOpAnim = function(slot0)
	if slot0.callback then
		slot0.timer:Stop()

		slot0.timer = nil

		slot0.opAnim:SetTrigger("empty")
		slot0.callback()

		slot0.callback = nil

		setActive(slot0.opAnim.gameObject, false)
	end
end

slot0_0.OnDisplayAwardDone = function(slot0, slot1)
	slot0.awardDisplayView:ExecuteAction("AddPlan", slot1)
end

slot0_0.init = function(slot0)
	slot0.frame = slot0._tf:Find("bg")
	slot0.closeBtn = slot0._tf:Find("bg/frame/close_btn")
	slot0.levelInfoBtn = slot0._tf:Find("bg/frame/title/help")
	slot0.levelTxt = slot0._tf:Find("bg/frame/title/Text"):GetComponent(typeof(Text))
	slot0.scrollRect = slot0._tf:Find("bg/frame/scrollrect"):GetComponent("ScrollRect")
	slot0.scrollRectContent = slot0._tf:Find("bg/frame/scrollrect/content")
	slot0.batchBtn = slot0._tf:Find("bg/frame/batch")
	slot0.opAnim = slot0._tf:Find("animation"):GetComponent(typeof(Animator))
	slot0.UIlist = UIItemList.New(slot0.scrollRectContent, slot0.scrollRectContent:Find("tpl"))
	slot0.helpBtn = slot0._tf:Find("bg/frame/help")
	slot0.cntTxt = slot0._tf:Find("bg/frame/cnt/Text"):GetComponent(typeof(Text))
	slot0.cards = {}
	slot0.catteryDescPage = CatteryDescPage.New(slot0._tf, slot0.event, slot0.contextData)
	slot0.levelInfoPage = CommanderHomeLevelInfoPage.New(slot0._tf, slot0.event, slot0.contextData)
	slot0.awardDisplayView = CatteryOpAnimPage.New(slot0._tf, slot0.event)
	slot0.batchSelPage = CommanderHomeBatchSelPage.New(slot0._tf, slot0.event)
	slot0.flower = CatteryFlowerView.New(slot0._tf:Find("bg/frame/flower"))
	slot0.bubbleTF = slot0._tf:Find("bg/bubble")
	slot0.bubbleClean = slot0.bubbleTF:Find("clean")
	slot0.bubbleFeed = slot0.bubbleTF:Find("feed")
	slot0.bubblePlay = slot0.bubbleTF:Find("play")
end

slot0_0.RegisterEvent = function(slot0_1)
	slot0_1:bind(slot0_0.DESC_PAGE_CLOSE, function ()
		setActive(slot0_1.frame, true)
	end)
	slot0_1:bind(slot0_0.DESC_PAGE_OPEN, function ()
		setActive(slot0_1.frame, false)
	end)
end

slot0_0.didEnter = function(slot0_1)
	slot0_1:RegisterEvent()
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf, function ()
		if slot0_1.forbiddenClose then
			return
		end

		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.levelInfoBtn, function ()
		slot0_1.levelInfoPage:ExecuteAction("Show", slot0_1.home)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.cat_home_help.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.bubbleClean, function ()
		slot0_1:CancelOpAnim()
		slot0_1:emit(CommanderHomeMediator.ON_CLEAN)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.bubbleFeed, function ()
		slot0_1:CancelOpAnim()
		slot0_1:emit(CommanderHomeMediator.ON_FEED)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.bubblePlay, function ()
		slot0_1:CancelOpAnim()
		slot0_1:emit(CommanderHomeMediator.ON_PLAY)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.batchBtn, function ()
		slot0_1.batchSelPage:ExecuteAction("Update", slot0_1.home)
	end, SFX_PANEL)
	slot0_1.UIlist:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:OnUpdateItem(slot2, slot0_1.displays[slot1 + 1])
		end
	end)
	slot0_1:UpdateMain()
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
end

slot0_0.OnUpdateItem = function(slot0_1, slot1, slot2)
	local slot3_1
	slot3_1 = slot0_1.cards[slot1]

	if not slot3_1 then
		slot3_1 = CatteryCard.New(slot1)
		slot0_1.cards[slot1] = slot3_1
	end

	onButton(slot0_1, slot3_1._tf, function ()
		if not slot3_1.cattery:IsLocked() then
			slot0_1.catteryDescPage:ExecuteAction("Update", slot0_1.home, slot3_1.cattery)
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("cat_home_unlock"))
		end
	end, SFX_PANEL)
	slot3_1:Update(slot2)
end

slot0_0.UpdateMain = function(slot0)
	slot0.levelTxt.text = "LV." .. slot0.home:GetLevel()

	slot0:InitCatteries()
	slot0.flower:Update(slot0.home)
end

slot0_0.InitCatteries = function(slot0)
	local slot3, slot4
	slot0.displays = {}
	slot3 = 0
	slot4 = 0

	for slot8, slot9 in pairs(slot0.home:GetCatteries()) do
		table.insert(slot0.displays, slot9)

		if slot9:ExistCommander() then
			slot4 = slot4 + 1
		end

		if not slot9:IsLocked() then
			slot3 = slot3 + 1
		end
	end

	slot0.UIlist:align(#slot0.displays)
	slot0:UpdateBubble()

	slot0.cntTxt.text = slot4 .. "/" .. slot3
end

slot0_0.UpdateBubble = function(slot0)
	local slot2, slot3, slot4, slot5, slot8
	slot2 = false
	slot3 = false
	slot4 = false

	for slot8, slot9 in pairs(slot0.home:GetCatteries()) do
		if slot9:ExistCleanOP() and slot9:CommanderCanClean() then
			slot2 = true
		end

		if slot9:ExiseFeedOP() and slot9:CommanderCanFeed() then
			slot3 = true
		end

		if slot9:ExistPlayOP() and slot9:CommanderCanPlay() then
			slot4 = true
		end
	end

	slot5 = slot2 or slot3 or slot4

	setActive(slot0.bubbleTF, slot5)

	if LeanTween.isTweening(slot0.bubbleTF.gameObject) then
		LeanTween.cancel(slot0.bubbleTF.gameObject)
	end

	if slot5 then
		floatAni(slot0.bubbleTF, 20, 0.5, -1)

		slot8 = slot2

		setActive(slot0.bubbleClean, slot8)

		slot8 = slot3 and not slot2

		setActive(slot0.bubbleFeed, slot8)
		setActive(slot0.bubblePlay, slot4 and not slot3)
	end
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, pg.UIMgr.GetInstance()._normalUIMain)

	if LeanTween.isTweening(slot0.bubbleTF.gameObject) then
		LeanTween.cancel(slot0.bubbleTF.gameObject)
	end

	for slot4, slot5 in pairs(slot0.cards) do
		slot5:Dispose()
	end

	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end

	slot0.cards = nil

	slot0.flower:Dispose()

	slot0.flower = nil

	slot0.catteryDescPage:Destroy()

	slot0.catteryDescPage = nil

	slot0.levelInfoPage:Destroy()

	slot0.levelInfoPage = nil

	slot0.awardDisplayView:Destroy()
end

slot0_0.onBackPressed = function(slot0)
	if slot0.catteryDescPage:GetLoaded() and slot0.catteryDescPage:isShowing() then
		slot0.catteryDescPage:Hide()

		return
	end

	if slot0.levelInfoPage:GetLoaded() and slot0.levelInfoPage:isShowing() then
		slot0.levelInfoPage:Hide()

		return
	end

	if slot0.batchSelPage:GetLoaded() and slot0.batchSelPage:isShowing() then
		slot0.batchSelPage:Hide()
	end

	slot0_0.super.onBackPressed(slot0)
end

return slot0_0

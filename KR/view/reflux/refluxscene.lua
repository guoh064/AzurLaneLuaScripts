local slot0_0
slot0_0 = class("RefluxScene", import("..base.BaseUI"))
slot0_0.Sign = 1
slot0_0.Task = 2
slot0_0.PT = 3
slot0_0.Shop = 4
slot0_0.Summary = 5
slot0_0.Guide = 6

slot0_0.getUIName = function(slot0)
	return "RefluxUI"
end

slot0_0.init = function(slot0)
	slot0:findUI()
	slot0:initData()
	slot0:addListener()
end

slot0_0.didEnter = function(slot0)
	slot0:updateRedPotList()

	if not getProxy(RefluxProxy):isInRefluxTime() then
		slot0:closeView()

		return
	end

	if not slot0:tryOpenLetterView() then
		slot0:tryAutoOpenLastView()
	end

	slot0:updateDay()
	slot0:OverlayPanel(slot0._tf)
end

slot0_0.willExit = function(slot0)
	for slot4, slot5 in ipairs(slot0.viewList) do
		if slot5 and slot5:GetLoaded() then
			slot5:Destroy()
		end
	end

	if slot0.letterView then
		slot0.letterView:Destroy()

		slot0.letterView = nil

		return
	end

	slot0:UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0_0.onBackPressed = function(slot0)
	if slot0.letterView and slot0.letterView:isShowing() then
		slot0.letterView:Hide()

		return
	end

	slot0:closeView()
end

slot0_0.findUI = function(slot0)
	local slot1, slot2
	slot0.letterContainer = slot0._tf:Find("PanelLetter")
	slot0.panelContainer = slot0._tf:Find("PanelContainer")
	slot0.timeTF = slot0._tf:Find("left/time")
	slot0.remindTF = slot0._tf:Find("left/remind")
	slot2 = slot0.remindTF

	setText(slot2:Find("Text"), i18n("manuals_dont_remind_today"))

	slot0.remindToggle = slot0.remindTF:Find("toggle")
	slot1 = slot0._tf:Find("left/left_bar")
	slot0.letterBtn = slot1:Find("letter")
	slot0.signToggle = slot1:Find("view/tabs/sign")
	slot0.taskToggle = slot1:Find("view/tabs/task")
	slot0.ptToggle = slot1:Find("view/tabs/pt")
	slot0.shopToggle = slot1:Find("view/tabs/shop")
	slot0.summaryToggle = slot1:Find("view/tabs/summary")
	slot0.guideToggle = slot1:Find("view/tabs/guide")
	slot0.toggleList = {
		[slot0_0.Sign] = slot0.signToggle,
		[slot0_0.Task] = slot0.taskToggle,
		[slot0_0.PT] = slot0.ptToggle,
		[slot0_0.Shop] = slot0.shopToggle,
		[slot0_0.Summary] = slot0.summaryToggle,
		[slot0_0.Guide] = slot0.guideToggle
	}
	slot0.redPotList = {
		[slot0_0.Sign] = slot0.signToggle:Find("Red"),
		[slot0_0.Task] = slot0.taskToggle:Find("Red"),
		[slot0_0.PT] = slot0.ptToggle:Find("Red"),
		[slot0_0.Shop] = slot0.shopToggle:Find("Red"),
		[slot0_0.Summary] = slot0.summaryToggle:Find("Red"),
		[slot0_0.Guide] = slot0.guideToggle:Find("Red")
	}
	slot0.backBtn = slot1:Find("back")
	slot0.dayText = slot0._tf:Find("left/time/text")

	setText(slot0._tf:Find("left/time/icon"), i18n("reflux_word_1"))
	setText(slot0._tf:Find("left/time/icon1"), i18n("word_date"))
end

slot0_0.initData = function(slot0)
	slot0.curViewIndex = 0
	slot0.summaryView = RefluxSummaryView.New(slot0.panelContainer, slot0.event, slot0.contextData)
	slot0.guideView = RefluxGuideView.New(slot0.panelContainer, slot0.event, slot0.contextData)
	slot0.letterView = RefluxAnimationPlayer.New(pg.UIMgr.GetInstance().OverlayUITop)
	slot0.signView = RefluxSignView.New(slot0.panelContainer, slot0.event, slot0.contextData)
	slot0.taskView = RefluxTaskView.New(slot0.panelContainer, slot0.event, slot0.contextData)
	slot0.ptView = RefluxPTView.New(slot0.panelContainer, slot0.event, slot0.contextData)
	slot0.shopView = RefluxShopView.New(slot0.panelContainer, slot0.event, slot0.contextData)
	slot0.viewList = {
		[slot0_0.Sign] = slot0.signView,
		[slot0_0.Task] = slot0.taskView,
		[slot0_0.PT] = slot0.ptView,
		[slot0_0.Shop] = slot0.shopView,
		[slot0_0.Summary] = slot0.summaryView,
		[slot0_0.Guide] = slot0.guideView
	}
end

slot0_0.addListener = function(slot0_1)
	local slot3
	onToggle(slot0_1, slot0_1.remindToggle, function (slot0)
		getProxy(RefluxProxy):SetStopRemind(slot0)
	end)

	slot3 = getProxy(RefluxProxy)

	triggerToggle(slot0_1.remindToggle, slot3:GetStopRemind())
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:onBackPressed()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.letterBtn, function ()
		slot0_1:switchLetter()
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.signToggle, function (slot0)
		if slot0 == true then
			slot0_1:switchPage(slot0_0.Sign)
		end
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.taskToggle, function (slot0)
		if slot0 == true then
			slot0_1:switchPage(slot0_0.Task)
		end
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.ptToggle, function (slot0)
		if slot0 == true then
			slot0_1:switchPage(slot0_0.PT)
		end
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.shopToggle, function (slot0)
		if slot0 == true then
			slot0_1:switchPage(slot0_0.Shop)
			slot0_1:updateRedPotList()
		end
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.summaryToggle, function (slot0)
		if slot0 == true then
			slot0_1:switchPage(slot0_0.Summary)
		end
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.guideToggle, function (slot0)
		if slot0 == true then
			slot0_1:switchPage(slot0_0.Guide)
		end
	end, SFX_PANEL)
end

slot0_0.tryOpenLetterView = function(slot0)
	return false
end

slot0_0.TriggerToggle = function(slot0, slot1)
	triggerToggle(slot0.toggleList[slot1], true)
end

slot0_0.IsManualsView = function(slot0, slot1)
	return slot1 == slot0_0.Summary or slot1 == slot0_0.Guide
end

slot0_0.switchPage = function(slot0, slot1)
	slot2 = slot0:IsManualsView(slot1)

	setActive(slot0.timeTF, not slot2)
	setActive(slot0.remindTF, slot2)

	if slot0.curViewIndex ~= slot1 then
		slot3 = slot0.viewList[slot1]

		slot3:Load()
		slot3:ActionInvoke("Show")
		slot3:ActionInvoke("updateOutline")

		if slot0.curViewIndex > 0 then
			slot0.viewList[slot0.curViewIndex]:Hide()
		end

		slot0.curViewIndex = slot1
		slot0.contextData.lastViewIndex = slot1
	end
end

slot0_0.tryAutoOpenLastView = function(slot0)
	if slot0.contextData.lastViewIndex then
		triggerToggle(slot0.toggleList[slot0.contextData.lastViewIndex], true)
	elseif getProxy(RefluxProxy):isCanSign() then
		triggerToggle(slot0.toggleList[slot0_0.Sign], true)
	else
		triggerToggle(slot0.toggleList[slot0_0.Summary], true)
	end
end

slot0_0.switchLetter = function(slot0_1)
	local slot1, slot3
	slot1 = getProxy(RefluxProxy)
	slot3 = slot0_1.letterView

	slot3:ExecuteAction("Play4Review", slot1:GetRefluxBgs(), function ()
		slot0_1.letterView:Hide()
	end)
end

slot0_0.updateRedPotList = function(slot0)
	local slot1, slot2, slot3
	slot1 = RefluxTaskView.isAnyTaskCanGetAward()
	slot2 = RefluxPTView.isAnyPTCanGetAward()
	slot3 = RefluxShopView.isShowRedPot()

	setActive(slot0.redPotList[slot0_0.Sign], false)
	setActive(slot0.redPotList[slot0_0.Task], slot1)
	setActive(slot0.redPotList[slot0_0.PT], slot2)
	setActive(slot0.redPotList[slot0_0.Shop], slot3)
end

slot0_0.updateDay = function(slot0)
	slot2 = pg.TimeMgr.GetInstance()
	slot3 = #pg.return_sign_template.all

	setText(slot0.dayText, slot3 - math.clamp(slot2:DiffDay(getProxy(RefluxProxy).returnTimestamp, slot2:GetServerTime()), 0, slot3 - 1))
end

return slot0_0

local slot0_0, slot1_0
slot0_0 = class("PSSHei5Scene", import("view.base.BaseUI"))
slot0_0.optionsPath = {
	"top/home"
}
slot0_0.PAGE_AWARD = "award"
slot0_0.PAGE_TASK = "task"
slot1_0 = slot0_0.PAGE_AWARD

slot0_0.getUIName = function(slot0)
	return "PSSHei5UI"
end

slot0_0.setActivity = function(slot0, slot1)
	slot0.activity = slot1

	for slot5, slot6 in pairs(slot1:GetHei5Info()) do
		slot0[slot5] = slot6
	end

	slot0.contextData.phase = slot0.phase
	slot0.helpBtnTip = "blackfriday_battlepass_main_help_" .. pg.black_friday_battlepass_event_pt[slot0.activity.id].map_name
end

slot0_0.initTplVar = function(slot0)
	slot0.awardPageCls = PSSHei5AwardPage
	slot0.taskPageCls = PSSHei5TaskPage
	slot0.chargePageCls = PSSCruiseChargePage
	slot0.dayTextTip = "blackfriday_battlepass_main_time_title"
	slot0.titleTextTip = "activity_ninjia_main_title"
	slot0.rewardTip = "blackfriday_battlepass_rewards"
	slot0.missionTip = "blackfriday_battlepass_mission"
end

slot0_0.init = function(slot0_1)
	local slot1, slot2, slot4
	slot0_1:initTplVar()

	slot1 = slot0_1._tf
	slot0_1.topUI = slot1:Find("top")
	slot1 = slot0_1.topUI
	slot0_1.titleTF = slot1:Find("title/Text")
	slot1 = slot0_1.topUI
	slot0_1.helpBtn = slot1:Find("help")
	slot1 = slot0_1.topUI
	slot1 = slot1:Find("day/Text")
	slot0_1.dayTxt = slot1:GetComponent(typeof(Text))
	slot1 = slot0_1._tf
	slot0_1.phaseTF = slot1:Find("frame/phase")
	slot1 = slot0_1._tf
	slot0_1.frame = slot1:Find("frame")
	slot1 = slot0_1._tf
	slot0_1.btnPay = slot1:Find("frame/phase/btn_pay")
	slot1 = slot0_1.frame
	slot0_1.item = slot1:Find("phase/award/tpl")
	slot1 = slot0_1.frame
	slot0_1.items = slot1:Find("phase/award")
	slot0_1.itemList = UIItemList.New(slot0_1.items, slot0_1.item)

	setActive(slot0_1.item, false)

	slot2 = slot0_1.frame

	setText(slot2:Find("toggles/award/selected/Text"), i18n(slot0_1.rewardTip))

	slot2 = slot0_1.frame

	setText(slot2:Find("toggles/award/unselected/Text"), i18n(slot0_1.rewardTip))

	slot2 = slot0_1.frame

	setText(slot2:Find("toggles/task/selected/Text"), i18n(slot0_1.missionTip))

	slot2 = slot0_1.frame

	setText(slot2:Find("toggles/task/unselected/Text"), i18n(slot0_1.missionTip))

	slot4 = slot0_1._tf
	slot4 = slot0_1._tf
	slot0_1.pages = {
		[slot0_0.PAGE_AWARD] = slot0_1.awardPageCls.New(slot4:Find("frame/award_container"), slot0_1.event, slot0_1.contextData),
		[slot0_0.PAGE_TASK] = slot0_1.taskPageCls.New(slot4:Find("frame/task_container"), slot0_1.event, slot0_1.contextData)
	}
	slot1 = slot0_1._tf
	slot0_1.togglesTF = slot1:Find("frame/toggles")

	eachChild(slot0_1.togglesTF, function (slot0_2)
		onButton(slot0_1, slot0_2, function ()
			slot0_1.contextData.page = slot0_2.name

			slot0_1:SwitchPage()
		end, SFX_PANEL)
	end)

	slot0_1.contextData.windowForCharge = slot0_1.chargePageCls.New(slot0_1._tf, slot0_1.event)
end

slot0_0.didEnter = function(slot0_1)
	local slot1
	onButton(slot0_1, slot0_1.topUI:Find("title/back"), function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.NewStyleMsgboxMgr.GetInstance()

		slot0:Show(pg.NewStyleMsgboxMgr.TYPE_COMMON_HELP, {
			helps = i18n(slot0_1.helpBtnTip)
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnPay, function ()
		slot0_1.contextData.windowForCharge:ExecuteAction("ShowBuyWindow")
	end, SFX_CONFIRM)

	slot1 = slot0_1.activity.stopTime - pg.TimeMgr.GetInstance():GetServerTime()
	slot0_1.dayTxt.text = i18n(slot0_1.dayTextTip) .. i18n("battlepass_main_time", math.floor(slot1 / 86400), math.floor(slot1 % 86400 / 3600))

	slot0_1:UpdatePhase()
	slot0_1:UpdateAwardTip()
	triggerButton(slot0_1.togglesTF:Find(slot0_1.contextData.page or slot1_0))
	slot0_1:SetAward()
end

slot0_0.SetAward = function(slot0_1)
	slot0_1.config_client = slot0_1.activity:getConfig("config_client")[2]
	slot0_1.taskProxy = getProxy(TaskProxy)

	slot0_1.itemList:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventInit then
			local slot4_2
			slot3 = slot2:Find("item")
			slot4_2 = Drop.Create({
				slot0_1.config_client[slot1 + 1][1],
				slot0_1.config_client[slot1 + 1][2],
				slot0_1.config_client[slot1 + 1][3]
			})

			updateDrop(slot3, slot4_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(BaseUI.ON_NEW_STYLE_DROP, {
					drop = slot4_2
				})
			end, SFX_PANEL)
		end
	end)
	slot0_1.itemList:align(#slot0_1.config_client)
end

slot0_0.UpdatePhase = function(slot0)
	local slot1
	setText(slot0.phaseTF:Find("Text"), slot0.phase)

	if slot0.phase < #slot0.awardList then
		slot1 = slot0.phase == 0 and 0 or slot0.awardList[slot0.phase].pt
		slot2 = slot0.pt - slot1
		slot3 = slot0.awardList[slot0.phase + 1].pt - slot1
		slot0.phaseTF:Find("slider"):GetComponent(typeof(Image)).fillAmount = slot2 / slot3

		setText(slot0.phaseTF:Find("progress/progress1"), slot2)
		setText(slot0.phaseTF:Find("progress/progress2"), "/" .. slot3)
	else
		slot0.phaseTF:Find("slider"):GetComponent(typeof(Image)).fillAmount = 1

		setText(slot0.phaseTF:Find("progress/progress1"), "MAX")
		setActive(slot0.phaseTF:Find("progress/progress2"), false)
	end

	slot0.contextData.phase = slot0.phase

	setActive(slot0.btnPay, not slot0.isPay)

	if not slot0.isPay and not pg.TimeMgr.GetInstance():inTime(pg.pay_data_display[slot0.chargePageCls.GetPassID()].time) then
		setActive(slot0.btnPay, false)
	end

	setText(slot0.titleTF, i18n(slot0.titleTextTip))
end

slot0_0.OnChargeSuccess = function(slot0, slot1)
	slot0.contextData.windowForCharge:ExecuteAction("ShowUnlockWindow", slot1)
end

slot0_0.UpdateAwardTip = function(slot0)
	setActive(slot0.togglesTF:Find("award/tip"), #slot0.activity:GetHei5UnreceiveAward() > 0)
end

slot0_0.SwitchPage = function(slot0_1)
	local slot1
	for slot4, slot5 in pairs(slot0_1.pages) do
		if slot4 == slot0_1.contextData.page then
			slot5:ExecuteAction("Flush")
		else
			slot5:ExecuteAction("Hide")
		end
	end

	eachChild(slot0_1.togglesTF, function (slot0)
		setActive(slot0:Find("unselected"), slot0.name ~= slot0_1.contextData.page)
		setActive(slot0:Find("selected"), slot0.name == slot0_1.contextData.page)
	end)

	slot1 = slot0_1.contextData.page == slot0_0.PAGE_SHOP
end

slot0_0.UpdateView = function(slot0)
	slot0.pages[slot0.contextData.page]:ExecuteAction("Flush")
end

slot0_0.UpdateAwardPage = function(slot0)
	slot0:UpdateAwardTip()
	slot0.pages[slot0_0.PAGE_AWARD]:ExecuteAction("UpdateActivity", slot0.activity)
end

slot0_0.UpdateTaskPage = function(slot0)
	slot0.pages[slot0_0.PAGE_TASK]:ExecuteAction("UpdateActivity", slot0.activity)
end

slot0_0.onBackPressed = function(slot0)
	if slot0.contextData.windowForCharge and slot0.contextData.windowForCharge:GetLoaded() and slot0.contextData.windowForCharge:isShowing() then
		slot0.contextData.windowForCharge:Hide()

		return
	end

	slot0_0.super.onBackPressed(slot0)
end

slot0_0.willExit = function(slot0)
end

return slot0_0

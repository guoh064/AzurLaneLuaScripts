local slot0_0
slot0_0 = class("MallScene", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "MallUI"
end

slot0_0.init = function(slot0_1)
	slot0_1.animDft = slot0_1._tf:GetComponent(typeof(DftAniEvent))

	slot0_1.animDft:SetEndEvent(function (slot0)
		slot0_0.super.onBackPressed(slot0_1)
	end)
	onButton(slot0_1, slot0_1.uiBackBtn, function ()
		slot0_1:onBackPressed()
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.uiHomeBtn, function ()
		slot0_1:quickExitFunc()
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.uiHelpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.mall_help.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiMapBtn, function ()
		slot0_1:emit(MallMediator.CHANGE_SCENE, SCENE.MALL_MAP)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiBookBtn, function ()
		slot0_1:emit(MallMediator.GO_SUBLAYER, Context.New({
			mediator = MallStoryLineMediator,
			viewComponent = MallStoryLineLayer
		}))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiOrderBtn, function ()
		slot0_1:emit(MallMediator.GO_SUBLAYER, Context.New({
			mediator = MallOrderMediator,
			viewComponent = MallOrderLayer,
			data = {
				onExit = function ()
					slot0_1:UpdateData()
					slot0_1:UpdateView()
				end
			}
		}))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiSummaryBtn, function ()
		slot0_1:ShowSummaryBox()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiAwardBtn, function ()
		slot0_1:emit(MallMediator.GO_SUBLAYER, Context.New({
			mediator = MallAwardMediator,
			viewComponent = MallAwardLayer,
			data = {
				onExit = function ()
					slot0_1:UpdateData()
					slot0_1:UpdateView()
				end
			}
		}))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiRightUpgradeBtn, function ()
		setActive(slot0_1.uiRightUpgradeTF, true)
		setActive(slot0_1.uiRightSummaryTF, false)
		setText(slot0_1.uiRightTitleText, i18n("mall_right_title_summary"))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiRightSummaryBtn, function ()
		setActive(slot0_1.uiRightSummaryTF, true)
		setActive(slot0_1.uiRightUpgradeTF, false)
		setText(slot0_1.uiRightTitleText, i18n("mall_right_title_upgrade"))
	end, SFX_PANEL)

	slot0_1.upgradeUIList = UIItemList.New(slot0_1.uiUpgradeConditionTF, slot0_1.uiUpgradeConditionTF:Find("tpl"))

	slot0_1.upgradeUIList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateConditionTpl(slot1, slot2)
		end
	end)

	slot0_1.upgradeBox = MallUpgradeBox.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)
	slot0_1.settleBox = MallSettleBox.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)
	slot0_1.summaryBox = MallSummaryBox.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)

	setText(slot0_1.uiTitleText, i18n("mall_title"))
	setText(slot0_1.uiTitleEnText, i18n("mall_title_en"))
	setText(slot0_1.uiRoundHeaderText, i18n("mall_round_header"))
	setText(slot0_1.uiLevelHeaderText, i18n("mall_level_header"))
	setText(slot0_1.uiRightUpgradeTF:Find("max/Text"), i18n("mall_level_max"))
end

slot0_0.didEnter = function(slot0)
	slot0:UpdateData()
	slot0:UpdateView()
	triggerButton(slot0.uiRightSummaryBtn)
end

slot0_0.UpdateData = function(slot0)
	slot0.activity = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_MALL)

	assert(slot0.activity and not slot0.activity:isEnd(), "not exist mall act, type: " .. ActivityConst.ACTIVITY_TYPE_MALL)

	slot0.levelDate = slot0.activity:GetLevelData()
	slot0.conditionList = slot0.levelDate:getConfig("upgrade_task")
	slot0.conditionDescList = slot0.levelDate:getConfig("upgrade_task_desc")
	slot2 = ActivityPtData.New(getProxy(ActivityProxy):getActivityById(slot0.activity:getConfig("config_id")))
	slot0.curPt = slot2.count
	slot0.ptTargets = slot2.targets
	slot0.ptUnlockStamps = slot2:GetDayUnlockStamps()
end

slot0_0.UpdateView = function(slot0)
	setText(slot0.uiGoldText, slot0.activity:GetGold())
	setText(slot0.uiRoundText, slot0.activity:GetRound())
	setText(slot0.uiLevelText, slot0.levelDate.level)

	slot1 = slot0.levelDate:IsMaxLevel()

	setActive(slot0.uiRightUpgradeTF:Find("conditions"), not slot1)
	setActive(slot0.uiRightUpgradeTF:Find("max"), slot1)
	slot0.upgradeUIList:align(slot1 and 0 or #slot0.conditionList)
	slot0:UpdateFloors()
	slot0:UpdateOrderBtn()
	slot0:UpdateTips()
	slot0:UpdateStartBtn()
end

slot0_0.UpdateOrderBtn = function(slot0)
	setActive(slot0.uiOrderTimeTF, false)

	slot0.orderData = slot0.activity:GetOrderData()

	if slot0.orderData.id ~= 0 then
		if pg.TimeMgr.GetInstance():GetServerTime() < slot0.orderData:GetEndTime() then
			setActive(slot0.uiOrderTimeTF, true)
			slot0:StartTimer()
		end
	else
		slot0:StopTimer()
	end
end

slot0_0.UpdateTips = function(slot0)
	setActive(slot0.uiAwardTip, slot0_0.IsAwardTip())
	setActive(slot0.uiOrderTip, slot0_0.IsOrderTip())
	setActive(slot0.uiMapTip, slot0_0.IsMapTip())
end

slot0_0.UpdateStartBtn = function(slot0_1)
	local slot1, slot3_1, slot4_1, slot5_1, slot8_1
	slot1 = false

	for slot5_1, slot6 in ipairs(slot0_1.activity:GetFloorList()) do
		if slot6:IsUnlock() and slot6:GetStaffList()[1] ~= 0 then
			slot1 = false

			break
		end

		slot1 = true
	end

	if slot1 then
		setActive(slot0_1.uiStartBtn, false)
		setActive(slot0_1.uiStartGreyBtn, true)
		onButton(slot0_1, slot0_1.uiStartGreyBtn, function ()
			pg.TipsMgr.GetInstance():ShowTips(i18n("mall_floor_all_empty_tip"))
		end, SFX_PANEL)

		return
	end

	slot3_1, slot4_1, slot5_1 = (function ()
		local slot0, slot6
		slot0 = pg.TimeMgr.GetInstance()

		for slot4, slot5 in ipairs(slot0_1.ptTargets) do
			slot6 = slot0_1.ptUnlockStamps[slot4]

			if slot6 and slot0:GetServerTime() < slot6 then
				return slot4, slot0:STimeDescS(slot6, "%m"), slot0:STimeDescS(slot6, "%d")
			end
		end

		return nil
	end)()
	slot8_1 = slot0_1.ptTargets[slot3_1 and slot3_1 - 1 or #slot0_1.ptTargets] <= slot0_1.curPt + slot0_1.activity:GetGold()

	setActive(slot0_1.uiStartBtn, not slot8_1 or not slot3_1)
	onButton(slot0_1, slot0_1.uiStartBtn, function ()
		if slot8_1 and slot3_1 then
			return
		end

		slot0_1:emit(MallMediator.SETTLE_ROUND, slot0_1.activity.id)
	end, SFX_PANEL)
	setActive(slot0_1.uiStartGreyBtn, slot8_1 and slot3_1)
	onButton(slot0_1, slot0_1.uiStartGreyBtn, function ()
		if not slot8_1 then
			return
		end

		if slot3_1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("mall_unlock_date_tip", slot4_1, slot5_1))
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("mall_finished_all_tip"))
		end
	end, SFX_PANEL)
end

slot0_0.UpdateConditionTpl = function(slot0_1, slot1, slot2)
	local slot8, slot4_1, slot5_1, slot6_1
	slot4_1 = slot0_1.conditionList[slot1 + 1][2]
	slot5_1 = 0
	slot6_1 = 0

	switch(slot0_1.conditionList[slot1 + 1][1], {
		[MallLevel.CONDITION_TYPE.ROUND] = function ()
			slot5_1 = slot0_1.activity:GetRound()
			slot6_1 = slot4_1[1]
		end,
		[MallLevel.CONDITION_TYPE.ORDER] = function ()
			slot5_1 = #slot0_1.activity:GetOrderData():GetFinishedList()
			slot6_1 = slot4_1[1]
		end,
		[MallLevel.CONDITION_TYPE.ROUND_INCOME] = function ()
			slot5_1 = slot0_1.activity:GetLastIncome()
			slot6_1 = slot4_1[1]
		end,
		[MallLevel.CONDITION_TYPE.FLOOR_INCOME] = function ()
			slot5_1 = slot0_1.activity:GetFloorData()[slot4_1[1]]:GetLastIncome()
			slot6_1 = slot4_1[2]
		end
	})

	slot8 = slot6_1 <= slot5_1

	setActive(slot2:Find("unfinished"), not slot8)
	setActive(slot2:Find("finished"), slot8)
	setText(slot2:Find("Text"), string.gsub(string.gsub(slot0_1.conditionDescList[slot1 + 1], "$1", slot8 and slot5_1 or setColorStr(slot5_1, "#bd5d4a")), "$2", slot6_1))
end

slot0_0.UpdateFloors = function(slot0_1)
	eachChild(slot0_1.uiFloorsTF, function (slot0)
		slot0_1:UpdateFloorTpl(tonumber(slot0.name), slot0)
	end)
end

slot0_0.UpdateFloorTpl = function(slot0_1, slot1, slot2)
	local slot5, slot6, slot7, slot8, slot11, slot3_1, slot4_1
	slot3_1 = slot0_1.activity:GetFloor(slot1)
	slot4_1 = slot3_1:IsUnlock()

	setActive(slot2:Find("lock"), not slot4_1)

	if slot2:Find("sign") then
		setActive(slot2:Find("sign"), slot4_1)
	end

	slot5 = slot3_1:GetStaffList()
	slot6 = underscore.reduce(slot5, 0, function (slot0, slot1)
		return slot0 + (slot1 ~= 0 and 1 or 0)
	end)

	setActive(slot2:Find("bg"), slot6 ~= 0)
	setActive(slot2:Find("empty"), slot6 == 0)
	setText(slot2:Find("rank/Text"), slot6 .. "/" .. #slot5)

	slot7 = {}
	slot11 = slot0_1.levelDate.level

	for slot11, slot12 in ipairs(slot3_1:GetTargetInfos(slot11)) do
		table.insert(slot7, {
			cur = 0,
			id = slot11,
			base = slot12[1],
			max = slot12[2]
		})
	end

	for slot11, slot12 in ipairs(slot5) do
		if slot12 ~= 0 then
			for slot17, slot18 in ipairs(slot0_1.activity:GetStaff(slot12):GetAttrList()) do
				slot7[slot17].cur = slot7[slot17].cur + slot18
			end
		end
	end

	slot8 = underscore.select(slot7, function (slot0)
		return slot0.base ~= 0 and slot0.max ~= 0
	end)

	GetImageSpriteFromAtlasAsync("ui/mallui_atlas", "rank_" .. MallUtil.GetFloorRank(underscore.reduce(slot8, 0, function (slot0, slot1)
		return slot0 + slot1.cur
	end), underscore.reduce(slot8, 0, function (slot0, slot1)
		return slot0 + slot1.base
	end)), slot2:Find("rank"), true)
	onButton(slot0_1, slot2, function ()
		if not slot4_1 then
			return
		end

		slot0_1:emit(MallMediator.GO_SUBLAYER, Context.New({
			mediator = MallStaffMediator,
			viewComponent = MallStaffLayer,
			data = {
				floorId = slot3_1.id
			}
		}))
	end, SFX_PANEL)
end

slot0_0.StartTimer = function(slot0_1)
	slot0_1:StopTimer()

	slot0_1.orderEndTime = slot0_1.orderData:GetEndTime()
	slot0_1.timer = Timer.New(function ()
		local slot0
		slot0 = slot0_1.orderEndTime - pg.TimeMgr.GetInstance():GetServerTime()

		setText(slot0_1.uiOrderTimeTF:Find("Text"), pg.TimeMgr.GetInstance():DescCDTime(slot0))

		if slot0 <= 0 then
			slot0_1:UpdateOrderBtn()
			setActive(slot0_1.uiOrderTip, true)
		end
	end, 1, -1)

	slot0_1.timer:Start()
	slot0_1.timer.func()
end

slot0_0.StopTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.ShowUpgradeBox = function(slot0, slot1, slot2, slot3)
	slot0.upgradeBox:ExecuteAction("Show", slot1, slot2, slot3)
end

slot0_0.ShowSettleBox = function(slot0, slot1, slot2)
	slot0.settleBox:ExecuteAction("Show", slot1, slot2)
end

slot0_0.ShowSummaryBox = function(slot0)
	slot0.summaryBox:ExecuteAction("Show")
end

slot0_0.onBackPressed = function(slot0)
	if slot0.upgradeBox and slot0.upgradeBox:isShowing() then
		slot0.upgradeBox:ExecuteAction("Hide")

		return
	end

	if slot0.summaryBox and slot0.summaryBox:isShowing() then
		slot0.summaryBox:ExecuteAction("Hide")

		return
	end

	if slot0.settleBox and slot0.settleBox:isShowing() then
		slot0.settleBox:ExecuteAction("Hide")

		return
	end

	quickPlayAnimation(slot0._tf, "anim_MallUI_out")
end

slot0_0.willExit = function(slot0)
	slot0.animDft:SetEndEvent(nil)

	if slot0.upgradeBox then
		slot0.upgradeBox:Destroy()

		slot0.upgradeBox = nil
	end

	if slot0.settleBox then
		slot0.settleBox:Destroy()

		slot0.settleBox = nil
	end

	if slot0.summaryBox then
		slot0.summaryBox:Destroy()

		slot0.summaryBox = nil
	end

	slot0:StopTimer()
end

slot0_0.IsAwardTip = function()
	return MallAwardLayer.IsAwardTip() or MallAwardLayer.IsInputTip() or MallAwardLayer.IsTaskTip()
end

slot0_0.IsOrderTip = function()
	local slot0, slot1, slot3, slot4, slot2_1
	slot0 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_MALL)
	slot1 = slot0:GetOrderData()

	if slot1:IsFinishedAll() then
		return false
	end

	slot2_1 = slot1:GetFinishedList()
	slot4 = pg.activity_mall_custom_order[underscore.detect(pg.activity_mall_custom_order.all, function (slot0)
		return not table.contains(slot2_1, slot0)
	end)]

	if not (slot4.unlock_lv <= slot0:GetLevelData().level and slot4.unlock_time <= slot0:getDayIndex()) then
		slot3 = 0
	end

	return slot3 ~= 0 and (slot1.startTime == 0 or slot1:GetEndTime() <= pg.TimeMgr.GetInstance():GetServerTime())
end

slot0_0.IsMapTip = function()
	local slot0, slot1_1
	slot0 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_MALL)
	slot1_1 = slot0:GetTriggeredPointIds()

	return #underscore.select(slot0:GetLevelData():GetUnlockStoryIds(), function (slot0)
		local slot1
		slot1 = pg.activity_mall_story[slot0]

		return not table.contains(slot1_1, slot0) or slot1.type ~= MallActivity.POINT_TYPE.SITE and slot1.lua ~= "" and not pg.NewStoryMgr.GetInstance():IsPlayed(slot1.lua)
	end) > 0
end

return slot0_0

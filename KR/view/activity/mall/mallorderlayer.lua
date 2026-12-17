local slot0_0
slot0_0 = class("MallOrderLayer", import("view.base.BaseUI"))
slot0_0.STATUS = {
	EMPTY = 5,
	COMPLETE = 4,
	WAIT = 1,
	PREPARE = 2,
	DOING = 3
}

slot0_0.getUIName = function(slot0)
	return "MallOrderUI"
end

slot0_0.init = function(slot0_1)
	onButton(slot0_1, slot0_1.uiBackBtn, function ()
		slot0_1:closeView()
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
	onButton(slot0_1, slot0_1.uiStaffSureBtn, function ()
		setActive(slot0_1.uiOrderPanel, true)
		setActive(slot0_1.uiStaffPanel, false)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiOrderBtnsTF:Find("staff"), function ()
		setActive(slot0_1.uiOrderPanel, false)
		setActive(slot0_1.uiStaffPanel, true)
		slot0_1.scrollCom:SetTotalCount(#slot0_1.staffList)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiOrderBtnsTF:Find("start"), function ()
		slot0_1:emit(MallOrderMediator.START_ORDER, slot0_1.activity.id, slot0_1.showId, slot0_1.selectedIds)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiOrderBtnsTF:Find("complete"), function ()
		slot0_1:emit(MallOrderMediator.COMPLETE_ORDER, slot0_1.activity.id, slot0_1.showId)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiDialogueTF, function ()
		setActive(slot0_1.uiDialogueTF, false)
		existCall(slot0_1.completeCb)

		slot0_1.completeCb = nil
	end, SFX_PANEL)

	slot0_1.orderSlotUIList = UIItemList.New(slot0_1.uiOrderStaffTF, slot0_1.uiOrderStaffTF:Find("tpl"))

	slot0_1.orderSlotUIList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateOrderSlotTpl(slot1, slot2)
		end
	end)

	slot0_1.staffSlotUIList = UIItemList.New(slot0_1.uiStaffContentTF, slot0_1.uiStaffContentTF:Find("tpl"))

	slot0_1.staffSlotUIList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateStaffSlotTpl(slot1, slot2)
		end
	end)

	slot0_1.scrollCom = slot0_1.uiStaffScrollTF:GetComponent("LScrollRect")

	slot0_1.scrollCom.onInitItem = function(slot0)
		slot0_1:OnInitStaffItem(slot0)
	end

	slot0_1.scrollCom.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateStaffItem(slot0, slot1)
	end

	slot0_1.upgradeBox = MallUpgradeBox.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)

	setText(slot0_1.uiTitleText, i18n("mall_title"))
	setText(slot0_1.uiTitleEnText, i18n("mall_title_en"))
	setText(slot0_1.uiOrderBtnsTF:Find("staff/Text"), i18n("mall_order_btn_staff"))
	setText(slot0_1.uiOrderBtnsTF:Find("start/Text"), i18n("mall_order_btn_start"))
	setText(slot0_1.uiOrderBtnsTF:Find("doing/Text"), i18n("mall_order_btn_doing"))
	setText(slot0_1.uiOrderBtnsTF:Find("complete/Text"), i18n("mall_order_btn_complete"))
end

slot0_0.didEnter = function(slot0)
	slot0:UpdateData()
	slot0:UpdateView()
	triggerButton(slot0.uiStaffSureBtn)
end

slot0_0.UpdateData = function(slot0)
	slot0.activity = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_MALL)
	slot0.level = slot0.activity:GetLevelData().level
	slot0.orderData = slot0.activity:GetOrderData()
	slot0.selectedIds = slot0.selectedIds or Clone(slot0.orderData:GetStaffList())
	slot0.finishedIds = slot0.orderData:GetFinishedList()
	slot0.staffList = slot0.activity:GetStaffList()
	slot0.cards = {}
end

slot0_0.ClearSelectedIds = function(slot0)
	slot0.selectedIds = nil
end

slot0_0.UpdateView = function(slot0)
	local slot1
	setText(slot0.uiGoldText, slot0.activity:GetGold())

	slot0.status = slot0:GetStatus()
	slot0.paintName, slot0.showWord, slot0.showName = slot0:GetPaintingInfo()

	if slot0.paintName ~= "" then
		slot0.paintingName = checkABExist("painting/" .. slot0.paintName .. "_n") and slot0.paintName .. "_n" or slot0.paintName

		slot0._loader:GetPaintingPrefab({
			slot0.uiPaintTF,
			slot0.paintingName,
			"duihua"
		}, false, nil)
		setText(slot0.uiOrderDescText, pg.activity_mall_custom_order[slot0.showId].desc)
		setText(slot0.uiOrderNameText, i18n("mall_order_char_header") .. slot0.showName)
	end

	slot1 = slot0.status ~= slot0_0.STATUS.WAIT and slot0.status ~= slot0_0.STATUS.EMPTY

	setActive(slot0.uiOrderPanel:Find("content"), slot1)
	setActive(slot0.uiOrderPanel:Find("empty"), not slot1)

	if slot1 then
		slot0:UpdateInfoPanel()
		slot0:StopNextTimer()
	else
		slot0:UpdateEmptyPanel()
	end

	slot0:CheckShowDialogue()
end

slot0_0.GetStatus = function(slot0_1)
	local slot2, slot3
	if slot0_1.orderData:IsFinishedAll() then
		return slot0_0.STATUS.EMPTY
	end

	slot0_1.showId = 0

	if slot0_1.orderData.id ~= 0 then
		slot0_1.showId = slot0_1.orderData.id

		return slot0_1.orderData:GetEndTime() <= pg.TimeMgr.GetInstance():GetServerTime() and slot0_0.STATUS.COMPLETE or slot0_0.STATUS.DOING
	else
		slot0_1.showId = underscore.detect(pg.activity_mall_custom_order.all, function (slot0)
			return not table.contains(slot0_1.finishedIds, slot0)
		end)
		slot2 = pg.activity_mall_custom_order[slot0_1.showId]
		slot3 = slot2.unlock_lv <= slot0_1.level and slot2.unlock_time <= slot0_1.activity:getDayIndex()

		return slot3 and slot0_0.STATUS.PREPARE or slot0_0.STATUS.WAIT
	end
end

slot0_0.GetPaintingInfo = function(slot0)
	local slot1_1, slot2_1
	slot1_1 = pg.activity_mall_custom_order[slot0.showId]
	slot2_1 = pg.ship_skin_template

	return switch(slot0.status, {
		[slot0_0.STATUS.WAIT] = function ()
			return "", "", ""
		end,
		[slot0_0.STATUS.PREPARE] = function ()
			return slot2_1[slot1_1.char].painting, slot1_1.word.intro_word[1], slot1_1.char_name or ""
		end,
		[slot0_0.STATUS.DOING] = function ()
			return slot2_1[slot1_1.char].painting, slot1_1.word.ongoing_word[1], slot1_1.char_name or ""
		end,
		[slot0_0.STATUS.COMPLETE] = function ()
			return slot2_1[slot1_1.char].painting, slot1_1.word.ongoing_word[1], slot1_1.char_name or ""
		end,
		[slot0_0.STATUS.EMPTY] = function ()
			return "", "", ""
		end
	})
end

slot0_0.CheckShowDialogue = function(slot0)
	setActive(slot0.uiPaintDialogueTF, false)

	if slot0.status ~= slot0_0.STATUS.WAIT and slot0.status ~= slot0_0.STATUS.EMPTY then
		setText(slot0.uiPaintDialogueTF:Find("Text"), slot0.showWord)
		setActive(slot0.uiPaintDialogueTF, true)
	end
end

slot0_0.ShowCompleteDialogue = function(slot0, slot1)
	slot0.completeCb = slot1

	slot0._loader:GetPaintingPrefab({
		slot0.uiDialogueTF:Find("paint"),
		slot0.paintName,
		"duihua"
	}, false, nil)
	setText(slot0.uiDialogueTF:Find("content/Text"), pg.activity_mall_custom_order[slot0.showId].word.finished_word[1])
	setActive(slot0.uiDialogueTF, true)
end

slot0_0.UpdateInfoPanel = function(slot0)
	slot0.showConfig = pg.activity_mall_custom_order[slot0.showId]

	slot0:UpdateStaffAndTarget()
	slot0:UpdataOrderInfo()
	slot0:UpdateBtns()
	slot0:SetTotalCount()
end

slot0_0.UpdateStaffAndTarget = function(slot0)
	slot0.curAttrs = {}
	slot0.targetAttrs = {}
	slot0.targetNum = 0

	for slot4, slot5 in ipairs(slot0.showConfig.order_need) do
		if slot4 == 1 then
			slot0.targetNum = slot5
		else
			table.insert(slot0.targetAttrs, slot5)
			table.insert(slot0.curAttrs, 0)
		end
	end

	for slot4, slot5 in ipairs(slot0.selectedIds) do
		for slot10, slot11 in ipairs(slot0.activity:GetStaff(slot5):GetAttrList()) do
			slot0.curAttrs[slot10] = slot0.curAttrs[slot10] + slot11
		end
	end

	slot0:UpdateStaffAttrsCond(slot0.uiStaffAttrsCondTF)
	slot0.orderSlotUIList:align(slot0.targetNum)
	slot0.staffSlotUIList:align(slot0.targetNum)

	if isActive(slot0.uiStaffPanel) then
		slot0.scrollCom:SetTotalCount(#slot0.staffList)
	end

	slot0:CheckStartBtn()
end

slot0_0.UpdateStaffAttrsCond = function(slot0, slot1)
	local slot2, slot9
	slot2 = slot1:Find("desc")

	setText(slot2:Find("Text"), i18n("mall_order_need_attrs_header"))

	slot3 = true
	slot0.needShowAttrIds = {}

	for slot7, slot8 in ipairs(slot0.targetAttrs) do
		slot9 = slot8 <= slot0.curAttrs[slot7]

		if not slot9 then
			slot3 = false
		end

		setActive(slot2:Find("list/" .. slot7), slot8 > 0)

		if slot8 > 0 then
			table.insert(slot0.needShowAttrIds, slot7)
			setText(slot2:Find("list/" .. slot7 .. "/Text"), setColorStr(slot0.curAttrs[slot7], slot9 and "#4c9922" or "#df6126") .. "/" .. slot8)
		end
	end

	setActive(slot1:Find("unfinished"), not slot3)
	setActive(slot1:Find("finished"), slot3)
end

slot0_0.UpdataOrderInfo = function(slot0)
	local slot2, slot1_1, slot5_1
	slot1_1 = underscore.map(slot0.showConfig.order_cost_show, function (slot0)
		slot1 = Drop.Create(slot0)

		return {
			text = i18n("word_consume") .. slot1.count .. slot1:getName(),
			isReach = slot1.count <= slot1:getOwnedCount()
		}
	end)

	slot0:UpdateStaffAttrsCond(slot0.uiOrderAttrsCondTF)

	slot2 = slot0.targetNum <= #slot0.selectedIds

	table.insert(slot1_1, 1, {
		text = i18n("mall_order_need_staff_header") .. setColorStr(#slot0.selectedIds, slot2 and "#4c9922" or "#df6126") .. "/" .. slot0.targetNum,
		isReach = slot2
	})
	UIItemList.StaticAlign(slot0.uiOrderCostTF, slot0.uiOrderCostTF:Find("tpl"), #slot1_1, function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			setText(slot2:Find("Text"), slot1_1[slot1 + 1].text)
			setActive(slot2:Find("unfinished"), not slot1_1[slot1 + 1].isReach)
			setActive(slot2:Find("finished"), slot1_1[slot1 + 1].isReach)
		end
	end)

	slot5_1 = underscore.map(slot0.showConfig.order_reward_show, function (slot0)
		slot1 = Drop.Create(slot0)

		return slot1:getName() .. "*" .. slot1.count
	end)

	UIItemList.StaticAlign(slot0.uiOrderAwardTF, slot0.uiOrderAwardTF:Find("tpl"), #slot5_1, function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			setText(slot2:Find("Text"), slot5_1[slot1 + 1])
		end
	end)
end

slot0_0.UpdateBtns = function(slot0)
	slot0:CheckStartBtn()
	setActive(slot0.uiOrderBtnsTF:Find("doing"), slot0.status == slot0_0.STATUS.DOING)
	setActive(slot0.uiOrderBtnsTF:Find("complete"), slot0.status == slot0_0.STATUS.COMPLETE)
	setActive(slot0.uiOrderBtnsTF:Find("time"), slot0.status == slot0_0.STATUS.DOING or slot0.status == slot0_0.STATUS.PREPARE)

	if slot0.status == slot0_0.STATUS.PREPARE then
		setText(slot0.uiOrderBtnsTF:Find("time/Text"), pg.TimeMgr.GetInstance():DescCDTime(slot0.showConfig.cost_time))
	end

	if slot0.status == slot0_0.STATUS.DOING then
		slot0:StartTimer()
	else
		slot0:StopTimer()
	end
end

slot0_0.CheckStartBtn = function(slot0)
	if slot0.status == slot0_0.STATUS.PREPARE then
		setActive(slot0.uiOrderBtnsTF:Find("start"), slot0:CanStart())
	else
		setActive(slot0.uiOrderBtnsTF:Find("start"), false)
	end
end

slot0_0.CanStart = function(slot0)
	if #slot0.selectedIds ~= slot0.targetNum then
		return false
	end

	if slot0.activity:GetGold() < slot0.showConfig.order_cost_gold then
		return false
	end

	for slot4, slot5 in ipairs(slot0.targetAttrs) do
		if slot0.curAttrs[slot4] < slot5 then
			return false
		end
	end

	for slot4, slot5 in ipairs(MallOrder.GetCost(slot0.showId)) do
		if slot5:getOwnedCount() < slot5.count then
			return false
		end
	end

	return true
end

slot0_0.UpdateEmptyPanel = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot6
	slot0:StopNextTimer()

	slot1 = slot0.uiOrderPanel:Find("empty")
	slot2 = slot1:Find("list/tip")

	setActive(slot2, slot0.status == slot0_0.STATUS.EMPTY)

	slot3 = slot1:Find("list/time")
	slot4 = slot1:Find("list/level")

	if slot0.status == slot0_0.STATUS.EMPTY then
		setText(slot2, i18n("mall_order_finished_all_tip"))
		setActive(slot3, false)
		setActive(slot4, false)
	else
		slot5 = pg.activity_mall_custom_order[slot0.showId]

		if slot0.level < slot5.unlock_lv then
			setText(slot4, i18n("mall_order_unlock_lv_tip", slot5.unlock_lv))
			setActive(slot4, true)
		else
			setActive(slot4, false)
		end

		slot6 = slot5.unlock_time - slot0.activity:getDayIndex()

		if slot6 > 0 then
			setText(slot3:Find("Text"), i18n("mall_order_wait_tip"))
			slot0:StartNextTimer(slot6)
			setActive(slot3, true)
		else
			setActive(slot3, false)
		end
	end
end

slot0_0.OnInitStaffItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = MallStaffCard.New(slot1)

	onButton(slot0_1, slot2_1._go, function ()
		local slot0_2, slot1_2
		if slot0_1.status ~= slot0_0.STATUS.PREPARE then
			return
		end

		if #slot0_1.selectedIds == slot0_1.targetNum then
			pg.TipsMgr.GetInstance():ShowTips(i18n("mall_staff_position_full_tip"))

			return
		end

		if table.contains(slot0_1.selectedIds, slot2_1.staff.id) then
			return
		end

		slot0_2, slot1_2 = slot2_1.staff:GetStatusInfos()

		if slot0_2 == MallStaff.STATUS.ORDER then
			return
		end

		seriesAsync({
			function (slot0_3)
				local slot1
				if slot0_2 == MallStaff.STATUS.FLOOR then
					slot1 = pg.MsgboxMgr.GetInstance()

					slot1:ShowMsgBox({
						content = i18n("mall_remove_floor_sure"),
						onYes = function ()
							slot0_1.activity:SetFloorStaff(slot1_2.floorId, slot1_2.floorIdx, 0)
							MallStaffLayer.CheckUpdateFloorStaffs(slot0_1.activity, slot0_3)
						end
					})
				else
					slot0_3()
				end
			end
		}, function ()
			table.insert(slot0_1.selectedIds, slot2_1.staff.id)
			slot0_1:UpdateInfoPanel()
		end)
	end, SFX_PANEL)

	slot0_1.cards[slot1] = slot2_1
end

slot0_0.OnUpdateStaffItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.cards[slot2]

	if not slot3 then
		slot0:OnInitStaffItem(slot2)

		slot3 = slot0.cards[slot2]
	end

	slot3:Update(slot0.staffList[slot1 + 1], slot0.selectedIds, false, slot0.needShowAttrIds)
end

slot0_0.UpdateOrderSlotTpl = function(slot0_1, slot1, slot2)
	local slot3
	slot3 = slot0_1.selectedIds[slot1 + 1]

	setActive(slot2:Find("icon"), slot3)

	if slot3 then
		MallStaffCard.StaticUpdateIcon(slot2:Find("icon"), slot0_1.activity:GetStaff(slot3).tid)
	end

	onButton(slot0_1, slot2, function ()
		if slot0_1.status ~= slot0_0.STATUS.PREPARE then
			return
		end

		setActive(slot0_1.uiOrderPanel, false)
		setActive(slot0_1.uiStaffPanel, true)
		slot0_1:SetTotalCount()
	end, SFX_PANEL)
end

slot0_0.SetTotalCount = function(slot0)
	table.sort(slot0.staffList, CompareFuncs({
		function (slot0)
			slot1, slot2 = slot0:GetStatusInfos()

			return slot1 == MallStaff.STATUS.FLOOR and 1 or 0
		end,
		function (slot0)
			return -slot0.id
		end
	}))

	if isActive(slot0.uiStaffPanel) then
		slot0.scrollCom:SetTotalCount(#slot0.staffList)
	end
end

slot0_0.UpdateStaffSlotTpl = function(slot0_1, slot1, slot2)
	local slot3_1
	slot3_1 = slot0_1.selectedIds[slot1 + 1]

	setActive(slot2:Find("icon"), slot3_1)

	if slot3_1 then
		MallStaffCard.StaticUpdateIcon(slot2:Find("icon"), slot0_1.activity:GetStaff(slot3_1).tid)
	end

	onButton(slot0_1, slot2:Find("icon"), function ()
		table.removebyvalue(slot0_1.selectedIds, slot3_1)
		slot0_1:UpdateInfoPanel()
	end, SFX_PANEL)
end

slot0_0.ShowUpgradeBox = function(slot0, slot1, slot2, slot3)
	slot0.upgradeBox:ExecuteAction("Show", slot1, slot2, slot3)
end

slot0_0.StartTimer = function(slot0_1)
	slot0_1:StopTimer()

	slot0_1.endTime = slot0_1.orderData:GetEndTime()
	slot0_1.timer = Timer.New(function ()
		local slot0
		slot0 = slot0_1.endTime - pg.TimeMgr.GetInstance():GetServerTime()

		setText(slot0_1.uiOrderBtnsTF:Find("time/Text"), pg.TimeMgr.GetInstance():DescCDTime(slot0))

		if slot0 <= 0 then
			slot0_1:UpdateData()
			slot0_1:UpdateView()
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

slot0_0.StartNextTimer = function(slot0_1, slot1)
	slot0_1:StopNextTimer()

	slot0_1.nextOrderTime = pg.TimeMgr.GetInstance():GetTimeToNextTime() + (slot1 - 1) * 86400
	slot0_1.nextTimer = Timer.New(function ()
		local slot0
		slot0 = slot0_1.nextOrderTime - pg.TimeMgr.GetInstance():GetServerTime()

		setText(slot0_1.uiOrderPanel:Find("empty/list/time/value"), pg.TimeMgr.GetInstance():DescCDTime(slot0))

		if slot0 <= 0 then
			slot0_1:UpdateData()
			slot0_1:UpdateView()
		end
	end, 1, -1)

	slot0_1.nextTimer:Start()
	slot0_1.nextTimer.func()
end

slot0_0.StopNextTimer = function(slot0)
	if slot0.nextTimer then
		slot0.nextTimer:Stop()

		slot0.nextTimer = nil
	end
end

slot0_0.onBackPressed = function(slot0)
	if slot0.upgradeBox and slot0.upgradeBox:isShowing() then
		slot0.upgradeBox:ExecuteAction("Hide")

		return
	end

	slot0_0.super.onBackPressed(slot0)
end

slot0_0.willExit = function(slot0)
	existCall(slot0.contextData.onExit)

	slot0.contextData.onExit = nil

	if slot0.upgradeBox then
		slot0.upgradeBox:Destroy()

		slot0.upgradeBox = nil
	end

	ClearLScrollrect(slot0.scrollCom)

	for slot4, slot5 in pairs(slot0.cards) do
		slot5:Dispose()
	end

	slot0.cards = {}

	slot0:StopTimer()
	slot0:StopNextTimer()
end

return slot0_0

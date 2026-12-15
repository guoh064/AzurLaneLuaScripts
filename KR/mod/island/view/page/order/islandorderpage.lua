local slot0_0
slot0_0 = class("IslandOrderPage", import("...base.IslandBasePage"))
slot0_0.ON_UPDADE = "IslandOrderPage:ON_UPDADE"

slot0_0.getUIName = function(slot0)
	return "IslandOrderUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.backBtn = slot0._tf:Find("adapt/top/back")
	slot0.favorBtn = slot0._tf:Find("adapt/top/favor_bg")
	slot0.levelTxt = slot0._tf:Find("adapt/top/favor_bg/level"):GetComponent(typeof(Text))
	slot0.expTxt = slot0._tf:Find("adapt/top/favor_bg/Text"):GetComponent(typeof(Text))
	slot0.charTr = slot0._tf:Find("adapt/bottom/char")
	slot0.chatTxt = slot0.charTr:Find("dialogue/Text"):GetComponent(typeof(Text))
	slot0.trendBtn = slot0._tf:Find("adapt/trend_btn")
	slot0.trendIco = slot0.trendBtn:Find("difficulty"):GetComponent(typeof(Image))
	slot0.trendTxt = slot0.trendBtn:Find("Text"):GetComponent(typeof(Text))
	slot0.orderContainer = slot0._tf:Find("map")
	slot0.upgradePage = IslandOrderUpgradePage.New(slot0._parentTf)
	slot0.countTxt = slot0._tf:Find("adapt/count_bg/Text"):GetComponent(typeof(Text))
	slot0.orderTplPool = OrderTplPool.New(slot0._tf:Find("root/orderTpl"), 3, 6)
	slot0.orderTpls = {}
	slot0.timers = {}
	slot0.disappearTimers = {}

	setActive(slot0.charTr, false)
	setText(slot0._tf:Find("adapt/top/title/Text"), i18n("island_order_title"))
end

slot0_0.OnHide = function(slot0)
	if slot0.upgradePage:GetLoaded() then
		slot0.upgradePage:Destroy()
		slot0.upgradePage:Reset()
	end
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf:Find("adapt/top/title/help"), function ()
		slot0_1:ShowMsgBox({
			type = IslandMsgBox.TYPE_WHITOUT_BTN,
			content = i18n("island_helpbtn_order")
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.favorBtn, function ()
		slot0_1:OpenPage(IslandOrderLevelInfoPage)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.trendBtn, function ()
		local slot1
		slot1 = getProxy(IslandProxy):GetIsland():GetOrderAgency():GetTendency()

		slot0_1:ShowMsgBox({
			type = IslandMsgBox.TYPE_ORDER_TENDENCY,
			title = i18n("island_order_difficulty"),
			selected = slot1,
			onYes = function (slot0)
				slot0_1:emit(IslandMediator.SET_ORDER_TENDENCY, slot0)
			end
		})
	end, SFX_PANEL)
	slot0_1:UpdateFavorBtn()
end

slot0_0.UpdateFavorBtn = function(slot0)
	setActive(slot0.favorBtn, getProxy(IslandProxy):GetIsland():GetOrderAgency():ExpSystemIsOpen())
end

slot0_0.AddListeners = function(slot0)
	slot0:AddListener(GAME.ISLAND_SUBMIT_ORDER_DONE, slot0.OnSubmitOrder)
	slot0:AddListener(GAME.ISLAND_REPLACE_ORDER_DONE, slot0.OnReplaceOrder)
	slot0:AddListener(IslandOrderAgency.GEN_NEW_ORDER, slot0.OnGenNewOrder)
	slot0:AddListener(IslandOrderAgency.UDPATE_ORDER, slot0.OnFlushOrder)
	slot0:AddListener(GAME.ISLAND_SET_ORDER_TENDENCY_DONE, slot0.OnOrderTendencyChanged)
	slot0:AddListener(IslandScene.ON_CHECK_ORDER_EXP_AWARD, slot0.OnCheckOrderExpAward)
	slot0:AddListener(slot0_0.ON_UPDADE, slot0.OnUpgrade)
	slot0:AddListener(IslandOrderAgency.ORDER_FINISH_UPDATE, slot0.OnUpdateFinishCnt)
	slot0:AddListener(GAME.ISLAND_USE_TICKET_DONE, slot0.OnUseTicketDone)
	slot0:AddListener(IslandAblityAgency.UNLOCK_SYSTEM, slot0.OnUnlockSystem)
end

slot0_0.RemoveListeners = function(slot0)
	slot0:RemoveListener(GAME.ISLAND_SUBMIT_ORDER_DONE, slot0.OnSubmitOrder)
	slot0:RemoveListener(GAME.ISLAND_REPLACE_ORDER_DONE, slot0.OnReplaceOrder)
	slot0:RemoveListener(GAME.ISLAND_SET_ORDER_TENDENCY_DONE, slot0.OnOrderTendencyChanged)
	slot0:RemoveListener(IslandOrderAgency.GEN_NEW_ORDER, slot0.OnGenNewOrder)
	slot0:RemoveListener(IslandOrderAgency.UDPATE_ORDER, slot0.OnFlushOrder)
	slot0:RemoveListener(slot0_0.ON_UPDADE, slot0.OnUpgrade)
	slot0:RemoveListener(IslandOrderAgency.ORDER_FINISH_UPDATE, slot0.OnUpdateFinishCnt)
	slot0:RemoveListener(GAME.ISLAND_USE_TICKET_DONE, slot0.OnUseTicketDone)
	slot0:RemoveListener(IslandAblityAgency.UNLOCK_SYSTEM, slot0.OnUnlockSystem)
end

slot0_0.OnUnlockSystem = function(slot0)
	slot0:UpdateFavorBtn()
	slot0:CheckOrderExpAward()
end

slot0_0.OnReset = function(slot0)
	slot0:Flush()
end

slot0_0.OnUpgrade = function(slot0, slot1)
	slot0.upgradePage:ExecuteAction("Show", slot1.level, slot1.callback)
end

slot0_0.OnOrderTendencyChanged = function(slot0)
	slot0:UpdateTrendBtn(getProxy(IslandProxy):GetIsland():GetOrderAgency())
end

slot0_0.OnSubmitOrder = function(slot0, slot1)
	slot2 = getProxy(IslandProxy):GetIsland():GetOrderAgency()

	slot0:UpdateExpPanel(slot2)
	slot0:UpdateOrderState(slot1.slotId)
	slot0:UpdateCount(slot2)

	slot3 = pairs
	slot4 = slot0.orderTpls or {}

	for slot6, slot7 in slot3(slot4) do
		slot0:UpdateOrderState(slot6)
	end
end

slot0_0.OnReplaceOrder = function(slot0, slot1)
	slot0:UpdateOrderState(slot1.slotId)
end

slot0_0.OnGenNewOrder = function(slot0, slot1)
	slot0:UpdateOrderState(slot1.slotId)
end

slot0_0.OnFlushOrder = function(slot0, slot1)
	slot0:UpdateOrderState(slot1.slotId)
end

slot0_0.OnUseTicketDone = function(slot0, slot1)
	if slot1.type == IslandUseTicketCommand.TYPES.ORDER_CD then
		slot0:UpdateOrderState(slot1.id)
	end
end

slot0_0.OnCheckOrderExpAward = function(slot0)
	slot0:CheckOrderExpAward()
end

slot0_0.OnUpdateFinishCnt = function(slot0)
	slot1 = getProxy(IslandProxy):GetIsland():GetOrderAgency()

	slot0:UpdateCount(slot1)
	slot0:UpdateExpPanel(slot1)
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)
	slot0:Flush()
end

slot0_0.Flush = function(slot0)
	slot1 = getProxy(IslandProxy):GetIsland():GetOrderAgency()

	slot0:UpdateExpPanel(slot1)
	slot0:GenOrderList(slot1)
	slot0:TriggerOrder(slot1)
	slot0:UpdateTrendBtn(slot1)
	slot0:UpdateCount(slot1)
	slot0:CheckOrderExpAward()
end

slot0_0.UpdateCount = function(slot0, slot1)
	slot2 = slot1:GetMaxFinishCount()
	slot0.countTxt.text = i18n("island_order_leftCnt_tip") .. slot2 - slot1:GetFinishCnt() .. "/" .. slot2
end

slot0_0.UpdateTrendBtn = function(slot0, slot1)
	slot2 = slot1:GetTendency()
	slot0.trendTxt.text = IslandOrderSlot.TENDENCY2CN(slot2)
	slot0.trendIco.sprite = GetSpriteFromAtlas("ui/IslandOrderUI_atlas", ({
		"icon_common",
		"icon_easy",
		"icon_hard"
	})[slot2 + 1])
end

slot0_0.CheckOrderExpAward = function(slot0_1)
	local slot1, slot3
	slot1 = getProxy(IslandProxy):GetIsland():GetOrderAgency()

	if not slot1:ExpSystemIsOpen() then
		slot0_1:CheckGuide()

		return
	end

	slot3 = {}

	for slot7, slot8_1 in ipairs(slot1:GetAllCanGetAwardList()) do
		table.insert(slot3, function (slot0)
			slot0_1:emit(IslandMediator.ON_GET_ORDER_EXP_AWARD, slot8_1, slot0)
		end)
	end

	seriesAsync(slot3, function ()
		slot0_1:CheckGuide()
	end)
end

slot0_0.CheckGuide = function(slot0)
	if getProxy(IslandProxy):GetIsland():GetTaskAgency():GetTask(IslandGuideChecker.ORDER_TASK_ID) then
		onDelayTick(function ()
			local slot2, slot0_2
			slot0_2 = getProxy(IslandProxy)
			slot0_2 = slot0_2:GetIsland()
			slot0_2 = slot0_2:GetInventoryAgency()
			slot2 = underscore.all(IslandGuideChecker.ORDER_NEED_ITEMS, function (slot0)
				return slot0[2] <= slot0_2:GetOwnCount(slot0[1])
			end) and {
				1,
				2
			}

			IslandGuideChecker.CheckGuideWithArgs("ISLAND_GUIDE_7", IslandGuideChecker.FINISH_TYPE.ON_GUIDE, nil, slot2 or {
				1,
				3
			})
		end, 0.2)
	end
end

slot0_0.TriggerOrder = function(slot0, slot1)
	local slot3, slot4, slot5, slot6
	slot3 = slot1:GetSlots()
	slot4 = slot3[slot1:GetCacheSelectedId()]

	if slot4 and not slot4:IsEmpty() then
		slot5 = slot0.orderTpls[slot4.id]

		if slot5 then
			triggerButton(slot5)
		end
	else
		slot5 = nil

		for slot9, slot10 in pairs(slot3) do
			if not slot10:IsEmpty() then
				slot5 = slot10

				break
			end
		end

		if slot5 then
			slot6 = slot0.orderTpls[slot5.id]

			if slot6 then
				triggerButton(slot6)
			end
		end
	end
end

slot0_0.GenOrderList = function(slot0, slot1)
	slot0:ReturnOrderTplList()

	for slot6, slot7 in pairs(slot1:GetSlots()) do
		slot0:NewOrderTpl(slot7.id)
		slot0:UpdateOrderState(slot7.id)
	end
end

slot0_0.NewOrderTpl = function(slot0, slot1)
	slot2 = slot0.orderTplPool:Dequeue()

	setParent(slot2, slot0.orderContainer)

	slot0.orderTpls[slot1] = slot2

	return slot2
end

slot0_0.ReturnOrderTplList = function(slot0)
	for slot4, slot5 in pairs(slot0.orderTpls) do
		slot0.orderTplPool:Enqueue(slot5)
	end

	slot0.orderTpls = {}
end

slot0_0.UpdateOrderState = function(slot0_1, slot1)
	local slot5, slot6, slot7, slot3_1, slot4_1
	slot3_1 = getProxy(IslandProxy):GetIsland():GetOrderAgency():GetSlot(slot1)
	slot4_1 = slot0_1.orderTpls[slot1]
	slot4_1 = slot4_1 or slot0_1:NewOrderTpl(slot1)

	slot0_1:RemoveLoadingTimer(slot1)
	slot0_1:RemoveDisappearTimer(slot1)
	slot0_1:ShowDiaglog(slot3_1)

	if not slot3_1 or slot3_1:IsEmpty() then
		removeOnButton(slot4_1)
		setActive(slot4_1, false)

		return
	end

	slot4_1.transform.localPosition = slot3_1:GetPosition()

	setActive(slot4_1, true)
	onButton(slot0_1, slot4_1, function ()
		slot0_1:ClickOrder(slot4_1, slot3_1)

		slot0_1.selected = slot4_1
	end, SFX_PANEL)

	slot5 = slot3_1:GetOrder()
	slot6 = slot3_1:CanSubmit()

	setActive(slot4_1.transform:Find("bg_urgent"), slot5:IsUrgency())
	setActive(slot4_1.transform:Find("bg_act"), slot5:IsActivity())
	setActive(slot4_1.transform:Find("sel"), slot0_1.selected and slot0_1.selected == slot4_1)
	setActive(slot4_1.transform:Find("finish"), slot6)
	setActive(slot4_1.transform:Find("easy"), slot5:GetTendency() == IslandOrderSlot.TENDENCY_TYPE_EASY)
	setActive(slot4_1.transform:Find("hard"), slot5:GetTendency() == IslandOrderSlot.TENDENCY_TYPE_HARD)

	slot7 = slot3_1:IsLoading()

	setActive(slot4_1.transform:Find("icon"), not slot7)
	setActive(slot4_1.transform:Find("loading"), slot7)
	setActive(slot4_1.transform:Find("bg/progress"), not slot7)
	GetImageSpriteFromAtlasAsync("island/IslandShipIcon/" .. slot5:GetRoleIcon(), "", slot4_1.transform:Find("icon"))

	if slot7 then
		slot0_1:AddLoadingTimer(slot4_1, slot3_1)
	end

	if slot5:IsUrgency() then
		slot0_1:AddDisappearTimer(slot4_1, slot3_1)
	end
end

slot0_0.AddDisappearTimer = function(slot0_1, slot1_1, slot2_1)
	local slot3_1
	slot0_1:RemoveDisappearTimer(slot2_1.id)

	slot3_1 = slot2_1:GetDisappearTime()

	if slot3_1 <= pg.TimeMgr.GetInstance():GetServerTime() then
		return
	end

	slot0_1.disappearTimers[slot2_1.id] = Timer.New(function ()
		local slot1
		slot1 = slot3_1 - pg.TimeMgr.GetInstance():GetServerTime()

		setText(slot1_1.transform:Find("bg_urgent/time_label/Text"), pg.TimeMgr.GetInstance():DescCDTime(slot1))

		if slot1 < 0 then
			slot0_1:UpdateOrderState(slot2_1.id)
		end
	end, 1, -1)

	slot0_1.disappearTimers[slot2_1.id].func()
	slot0_1.disappearTimers[slot2_1.id]:Start()
end

slot0_0.RemoveDisappearTimer = function(slot0, slot1)
	if slot0.disappearTimers[slot1] then
		slot0.disappearTimers[slot1]:Stop()

		slot0.disappearTimers[slot1] = nil
	end
end

slot0_0.ClickOrder = function(slot0, slot1, slot2)
	slot0:OpenPage(IslandOrderDescPage, slot2)
	slot0:ShowDiaglog(slot2)
	getProxy(IslandProxy):GetIsland():GetOrderAgency():SetCacheSelectedId(slot2.id)

	if slot0.selected then
		setActive(slot0.selected.transform:Find("sel"), false)
	end

	setActive(slot1.transform:Find("sel"), true)
end

slot0_0.ShowDiaglog = function(slot0, slot1)
	if not slot1 or not slot1:GetOrder() or slot1:IsEmpty() or slot1:IsLoading() then
		setActive(slot0.charTr, false)

		return
	end

	slot2 = slot1:GetOrder()

	setActive(slot0.charTr, true)
	GetImageSpriteFromAtlasAsync("island/IslandShipIconHalf/" .. slot2:GetRoleIcon(), "", slot0.charTr)

	slot0.chatTxt.text = slot2:GetDesc()
end

slot0_0.AddLoadingTimer = function(slot0_1, slot1_1, slot2_1)
	local slot6, slot3_1, slot4_1, slot5_1
	slot3_1 = function()
		slot0_1:UpdateOrderState(slot2_1.id)
	end

	slot4_1 = slot2_1:GetCanSubmitTime()
	slot5_1 = slot2_1:GetTotalTime()
	slot6 = Timer.New(function ()
		local slot1
		slot1 = slot4_1 - pg.TimeMgr.GetInstance():GetServerTime()

		setText(slot1_1.transform:Find("loading/time_label/Text"), pg.TimeMgr.GetInstance():DescCDTime(slot1))
		setFillAmount(slot1_1.transform:Find("loading/progress"), 1 - slot1 / slot5_1)

		if slot1 <= 0 then
			slot3_1()
		end
	end, 1, -1)

	slot6:Start()
	slot6.func()

	slot0_1.timers[slot2_1.id] = slot6
end

slot0_0.RemoveLoadingTimer = function(slot0, slot1)
	if slot0.timers[slot1] then
		slot0.timers[slot1]:Stop()

		slot0.timers[slot1] = nil
	end
end

slot0_0.RemoveAllLoadingTimer = function(slot0)
	for slot4, slot5 in pairs(slot0.timers) do
		slot5:Stop()
	end

	for slot4, slot5 in pairs(slot0.disappearTimers) do
		slot5:Stop()
	end

	slot0.disappearTimers = {}
	slot0.timers = {}
end

slot0_0.UpdateExpPanel = function(slot0, slot1)
	slot0.levelTxt.text = slot1:GetLevel()

	if slot1:IsMaxLevel() then
		slot0.expTxt.text = "MAX"
	else
		slot0.expTxt.text = slot1:GetExp() .. "/" .. math.max(1, slot1:GetNextTargetExp())
	end
end

slot0_0.OnDestroy = function(slot0)
	if slot0.upgradePage:GetLoaded() then
		slot0.upgradePage:Destroy()

		slot0.upgradePage = nil
	end

	if slot0.orderTplPool then
		slot0.orderTplPool:Dispose()

		slot0.orderTplPool = nil
	end

	slot0:RemoveAllLoadingTimer()
end

return slot0_0

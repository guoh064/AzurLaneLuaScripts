local slot0, slot1_0, slot2_0, slot3_0, slot4_0
slot0 = class("IslandShipOrderDelegatePage", import("...base.IslandBasePage"))
slot1_0 = 1
slot2_0 = 2
slot3_0 = 1
slot4_0 = 2

slot0.getUIName = function(slot0)
	return "IslandShipOrderDelegateUI"
end

slot0.OnLoaded = function(slot0)
	slot0.toggles = {
		[slot3_0] = slot0._tf:Find("frame/tags/request"),
		[slot4_0] = slot0._tf:Find("frame/tags/award")
	}
	slot0.toggleLabels = {
		[slot3_0] = i18n("island_ship_order_toggle_label_request"),
		[slot4_0] = i18n("island_ship_order_toggle_label_award")
	}
	slot0.confirmBtn = slot0._tf:Find("frame/confirm")
	slot0.cancelBtn = slot0._tf:Find("frame/cancel")
	slot0.refreshBtn = slot0._tf:Find("frame/refresh")
	slot0.speedUpBtn = slot0._tf:Find("frame/refresh/time")
	slot0.refreshTimeTxt = slot0._tf:Find("frame/refresh/time/Text"):GetComponent(typeof(Text))
	slot0.autoRefreshTimeTr = slot0._tf:Find("frame/list/label")
	slot0.autoRefreshTimeTxt = slot0._tf:Find("frame/list/label/Text/time"):GetComponent(typeof(Text))
	slot0.uiItemList = UIItemList.New(slot0._tf:Find("frame/list/content"), slot0._tf:Find("frame/list/content/tpl"))

	setText(slot0._tf:Find("frame/confirm/Text"), i18n("word_ok"))
	setText(slot0._tf:Find("frame/cancel/Text"), i18n("word_cancel"))
	setText(slot0._tf:Find("frame/list/label"), i18n("island_ship_order_delegate_auto_refresh_label"))
	setText(slot0._tf:Find("frame/list/label/Text"), i18n("island_ship_order_delegate_auto_refresh_time"))
end

slot0.IsEmptySlot = function(slot0)
	local slot1, slot2
	slot1 = slot0:GetIsland():GetOrderAgency()
	slot2 = slot1
	slot1 = slot1.GetShipOrderSlot(slot2, slot0.slotId)

	return slot1 and slot1:IsEmpty()
end

slot0.IsAnyLoadUp = function(slot0)
	local slot1, slot2
	slot1 = slot0:GetIsland():GetOrderAgency()
	slot2 = slot1
	slot1 = slot1.GetShipOrderSlot(slot2, slot0.slotId)

	return slot1 and slot1:GetOrder():IsAnyLoadUp()
end

slot0.CanExchange = function(slot0)
	local slot1, slot2
	slot1 = slot0:GetIsland():GetOrderAgency()
	slot2 = slot1
	slot1 = slot1.GetShipOrderSlot(slot2, slot0.slotId)

	return slot1 and slot1:CanTransport()
end

slot0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		if slot0_1:IsSelectMode() and slot0_1.selectedId then
			local slot0_2
			slot0_2 = slot0_1.selectedId

			if slot0_1:IsEmptySlot() then
				slot0_1:emit(IslandMediator.EXCHANGE_SHIP_ORDER, slot0_1.slotId, slot0_2)
			elseif slot0_1:IsAnyLoadUp() and not slot0_1:CanExchange() then
				pg.TipsMgr.GetInstance():ShowTip(i18n("island_order_ship_exchange_tip_2"))
			else
				slot0_1:ShowMsgBox({
					content = slot0_1:IsAnyLoadUp() and i18n("island_order_ship_exchange_tip_1") or i18n("island_order_ship_exchange_tip"),
					onYes = function ()
						slot0_1:emit(IslandMediator.EXCHANGE_SHIP_ORDER, slot0_1.slotId, slot0_2)
					end
				})
			end
		end

		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.refreshBtn, function ()
		slot0_1:ShowMsgBox({
			content = i18n("island_order_ship_reset_all"),
			onYes = function ()
				slot0_1:emit(IslandMediator.RESET_SHIP_ORDER)
			end
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.speedUpBtn, function ()
		slot0_1:OpenPage(IslandTicketUsePage, IslandUseTicketCommand.TYPES.SHIP_ORDER_RELOAD, 0)
	end, SFX_PANEL)
	slot0_1:InitToggles()
end

slot0.AddListeners = function(slot0)
	slot0:AddListener(GAME.ISLAND_RESET_SHIP_ORDER_DONE, slot0.OnResetShipOrderList)
	slot0:AddListener(GAME.ISLAND_USE_TICKET_DONE, slot0.OnUseTicketDone)
end

slot0.RemoveListeners = function(slot0)
	slot0:RemoveListener(GAME.ISLAND_RESET_SHIP_ORDER_DONE, slot0.OnResetShipOrderList)
	slot0:RemoveListener(GAME.ISLAND_USE_TICKET_DONE, slot0.OnUseTicketDone)
end

slot0.OnUseTicketDone = function(slot0, slot1)
	if slot1.type == IslandUseTicketCommand.TYPES.SHIP_ORDER_RELOAD then
		slot0:FlushRefreshBtn()
	end
end

slot0.OnResetShipOrderList = function(slot0)
	slot0:InitList()
	slot0:FlushRefreshBtn()
end

slot0.OnShow = function(slot0, slot1)
	slot0.slotId = slot1

	slot0:UpdateMode(slot1)
	slot0:FlushRefreshBtn()
	slot0:InitList()
	slot0:TriggerDefaultToggle()
end

slot0.IsSelectMode = function(slot0)
	return slot0.mode == slot2_0 and slot0.slotId ~= nil
end

slot0.UpdateMode = function(slot0, slot1)
	slot0.mode = slot1_0

	if slot1 then
		slot0.mode = slot2_0
	end
end

slot0.GetDisplays = function(slot0)
	local slot1
	slot1 = {}

	for slot6, slot7 in pairs(slot0:GetIsland():GetOrderAgency():GetDelegateList()) do
		if slot7:CanShow() then
			table.insert(slot1, slot7)
		end
	end

	return slot1
end

slot0.InitList = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_1:GetDisplays()

	slot0_1:RemoveNextAutoRefreshTimer()
	setActive(slot0_1.autoRefreshTimeTr, #slot1_1 <= 0)

	if #slot1_1 <= 0 then
		slot0_1.selectedId = nil

		slot0_1:AddNextAutoRefreshTimer()
		slot0_1.uiItemList:align(0)

		return
	end

	slot0_1.uiItemList:make(function (slot0, slot1_2, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateItem(slot2, slot1_1[slot1_2 + 1])
			onToggle(slot0_1, slot2, function (slot0)
				if slot0 then
					slot0_1.selectedId = slot1_1[slot1_2 + 1].id
				end
			end, SFX_PANEL)

			if slot1_2 == 0 then
				triggerToggle(slot2, true)
			end
		end
	end)
	slot0_1.uiItemList:align(#slot1_1)
end

slot0.AddNextAutoRefreshTimer = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_1:GetIsland():GetOrderAgency():GetNextAutoReloadDelegateTime()
	slot0_1.autoTimer = Timer.New(function ()
		local slot1
		slot1 = slot1_1 - pg.TimeMgr.GetInstance():GetServerTime()

		if slot1 < 0 then
			slot0_1:RemoveNextAutoRefreshTimer()

			slot0_1.autoRefreshTimeTxt.text = ""

			if #slot0_1:GetDisplays() > 0 then
				slot0_1:InitList()
			end
		else
			slot0_1.autoRefreshTimeTxt.text = pg.TimeMgr.GetInstance():DescCDTime(slot1)
		end
	end, 1, -1)

	slot0_1.autoTimer:Start()
	slot0_1.autoTimer.func()
end

slot0.RemoveNextAutoRefreshTimer = function(slot0)
	if slot0.autoTimer then
		slot0.autoTimer:Stop()

		slot0.autoTimer = nil
	end
end

slot0.UpdateItem = function(slot0, slot1, slot2)
	local slot4, slot6, slot3_1, slot5_1
	slot3_1 = slot2:GetRequestList()

	setText(slot1:Find("num"), "0" .. slot2.id)

	slot4 = UIItemList.New(slot1:Find("request"), slot1:Find("request/tpl"))

	slot4:make(function (slot0, slot1, slot2)
		local slot4, slot6
		if slot0 == UIItemList.EventUpdate then
			slot4 = Drop.New(slot3_1[slot1 + 1])

			GetImageSpriteFromAtlasAsync("island/" .. (slot4.icon or slot4:getConfig("icon")), "", slot2:Find("icon"))

			slot6 = slot4:getOwnedCount()

			setText(slot2:Find("cnt"), setColorStr(slot6 .. "/" .. slot4.count, slot4.count <= slot6 and "#39beff" or "#f36c6e"))
			setActive(slot2:Find("mark"), slot4.count <= slot6)
		end
	end)
	slot4:align(#slot3_1)

	slot5_1 = slot2:GetAwardList()
	slot6 = UIItemList.New(slot1:Find("award"), slot1:Find("award/tpl"))

	slot6:make(function (slot0, slot1, slot2)
		local slot3, slot4
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot5_1[slot1 + 1]
			slot4 = Drop.New(slot3)

			updateCustomDrop(slot2, Drop.New(slot3))
		end
	end)
	slot6:align(#slot5_1)
end

slot0.FlushRefreshBtn = function(slot0)
	slot1, slot2 = slot0:GetIsland():GetOrderAgency():CanRefreshShipOrderDelegate()

	setGray(slot0.refreshBtn, not slot1, true)
	setButtonEnabled(slot0.refreshBtn, slot1)
	setActive(slot0.refreshTimeTxt.gameObject.transform.parent, not slot1)
	slot0:RemoveRefreshTimer()

	if not slot1 then
		slot0:AddRefreshTimer(slot2)
	end
end

slot0.AddRefreshTimer = function(slot0_1, slot1_1)
	slot0_1.timer = Timer.New(function ()
		local slot1
		slot1 = slot1_1 - pg.TimeMgr.GetInstance():GetServerTime()

		if slot1 < 0 then
			slot0_1:RemoveRefreshTimer()

			slot0_1.refreshTimeTxt.text = ""

			slot0_1:FlushRefreshBtn()
		else
			slot0_1.refreshTimeTxt.text = pg.TimeMgr.GetInstance():DescCDTime(slot1)
		end
	end, 1, -1)

	slot0_1.timer:Start()
	slot0_1.timer.func()
end

slot0.RemoveRefreshTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0.InitToggles = function(slot0_1)
	for slot4_1, slot5 in pairs(slot0_1.toggles) do
		onToggle(slot0_1, slot5, function (slot0)
			slot0_1:SwitchPage(slot4_1)
		end, SFX_PANEL)
	end
end

slot0.SwitchPage = function(slot0, slot1_1)
	local slot2
	slot0.pageIndex = slot1_1

	for slot5, slot6 in pairs(slot0.toggles) do
		setText(slot6:Find("Text"), setColorStr(slot0.toggleLabels[slot5], slot5 == slot1_1 and "#F9B64B" or "#707172"))
	end

	slot2 = slot0.uiItemList

	slot2:each(function (slot0, slot1)
		setActive(slot1:Find("request"), slot1_1 == slot3_0)
		setActive(slot1:Find("award"), slot1_1 == slot4_0)
	end)
end

slot0.TriggerDefaultToggle = function(slot0)
	triggerToggle(slot0.toggles[slot3_0], true)
end

slot0.RemoveTimers = function(slot0)
	slot0:RemoveRefreshTimer()
	slot0:RemoveNextAutoRefreshTimer()
end

slot0.OnHide = function(slot0)
	slot0:RemoveTimers()

	slot0.selectedId = nil
end

slot0.OnExit = function(slot0)
	slot0:RemoveTimers()

	slot0.selectedId = nil
end

return slot0

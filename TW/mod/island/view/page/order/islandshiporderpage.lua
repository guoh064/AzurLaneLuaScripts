local slot0_0
slot0_0 = class("IslandShipOrderPage", import("...base.IslandBasePage"))
slot0_0.MODE_REQUEST_VIEW = 0
slot0_0.MODE_AWARD_VIEW = 1
slot0_0.EVENT_CLOSE_LOAD_UP = "IslandShipOrderPage:EVENT_CLOSE_LOAD_UP"

slot0_0.getUIName = function(slot0)
	return "IslandShipOrderUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.backBtn = slot0._tf:Find("adapt/back")
	slot0.uiSlots = UIItemList.New(slot0._tf:Find("frame/list"), slot0._tf:Find("frame/list/tpl"))
	slot0.onekeySlots = UIItemList.New(slot0._tf:Find("list_1"), slot0._tf:Find("list_1/onekey"))
	slot0.switchBtn = slot0._tf:Find("frame/switch")
	slot0.cards = {}
	slot0.loadUpPage = IslandShipOrderLoadUpPage.New(slot0._tf, slot0.event)
	slot0.canvasGroup = GetOrAddComponent(slot0._tf, typeof(CanvasGroup))
	slot0.delegateBtn = slot0._tf:Find("frame/event_btn")
	slot0.uilistAniamtion = slot0._tf:Find("frame/list"):GetComponent(typeof(Animation))

	setText(slot0._tf:Find("frame/switch/on/Text"), i18n("island_order_ship_page_req"))
	setText(slot0._tf:Find("frame/switch/off/Text"), i18n("island_order_ship_page_award"))
	setText(slot0._tf:Find("list_1/onekey/btn/Text"), i18n("island_order_ship_page_onekey_loadup"))
end

slot0_0.OnInit = function(slot0_1)
	local slot3
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("frame/help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.island_help_ship_order.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.delegateBtn, function ()
		slot0_1:OpenPage(IslandShipOrderDelegatePage)
	end, SFX_PANEL)
	slot0_1:bind(slot0_0.EVENT_CLOSE_LOAD_UP, function ()
		slot0_1:ClearSelected()
	end)
	triggerToggle(slot0_1.switchBtn, false)
	onToggle(slot0_1, slot0_1.switchBtn, function (slot0)
		slot0_1:SwitchMode(slot0)
	end, SFX_PANEL)
end

slot0_0.AddListeners = function(slot0)
	slot0:AddListener(GAME.ISLAND_SHIP_ORDER_OP_DONE, slot0.OnOrderUpdate)
	slot0:AddListener(GAME.ISLAND_USE_TICKET_DONE, slot0.OnUseTicketDone)
	slot0:AddListener(GAME.ISLAND_REFRESH_SHIP_ORDER_DONE, slot0.OnRefreshOrder)
	slot0:AddListener(IslandShipOrderCard.EVENT_CD_END, slot0.OnOrderReloadingEnd)
	slot0:AddListener(GAME.ISLAND_EXCHANGE_SHIP_ORDER_DONE, slot0.OnExchangeShipOrderDone)
	slot0:AddListener(GAME.ISLAND_RESET_SHIP_ORDER_DONE, slot0.OnResetShipOrderList)
end

slot0_0.RemoveListeners = function(slot0)
	slot0:RemoveListener(GAME.ISLAND_SHIP_ORDER_OP_DONE, slot0.OnOrderUpdate)
	slot0:RemoveListener(GAME.ISLAND_USE_TICKET_DONE, slot0.OnUseTicketDone)
	slot0:RemoveListener(GAME.ISLAND_REFRESH_SHIP_ORDER_DONE, slot0.OnRefreshOrder)
	slot0:RemoveListener(IslandShipOrderCard.EVENT_CD_END, slot0.OnOrderReloadingEnd)
	slot0:RemoveListener(GAME.ISLAND_EXCHANGE_SHIP_ORDER_DONE, slot0.OnExchangeShipOrderDone)
	slot0:RemoveListener(GAME.ISLAND_RESET_SHIP_ORDER_DONE, slot0.OnResetShipOrderList)
end

slot0_0.OnResetShipOrderList = function(slot0)
	slot0:FlushSlots()
end

slot0_0.OnExchangeShipOrderDone = function(slot0, slot1)
	slot0:OnRefreshOrder({
		id = slot1.id
	})
	slot0:UpdateOnekeyBtns()
end

slot0_0.OnOrderReloadingEnd = function(slot0)
	slot0:UpdateOnekeyBtns()
end

slot0_0.OnRefreshOrder = function(slot0, slot1)
	local slot3
	slot2 = slot1.id
	slot3 = nil

	for slot7, slot8 in pairs(slot0.cards) do
		if slot8.slot.id == slot2 then
			slot3 = slot8

			break
		end
	end

	if not slot3 then
		return
	end

	slot3:Flush(slot3.slot, slot0.mode)
	slot0:UpdateOnekeyBtns()
end

slot0_0.OnOrderUpdate = function(slot0_1, slot1_1)
	local slot2, slot3_1
	slot2 = slot1_1.id
	slot3_1 = nil

	for slot7, slot8 in pairs(slot0_1.cards) do
		if slot8.slot.id == slot2 then
			slot3_1 = slot8

			break
		end
	end

	if not slot3_1 then
		return
	end

	slot0_1:ClearSelected()

	slot0_1.canvasGroup.blocksRaycasts = false

	seriesAsync({
		function (slot0)
			slot3_1:PlayAniamtion(slot1_1.op, slot1_1.isLoadUpAll, slot0)
		end
	}, function ()
		local slot3
		slot0_1.canvasGroup.blocksRaycasts = true
		slot3 = slot0_1.mode

		slot3_1:Flush(slot3_1.slot, slot3)
		slot0_1:RegisterCardEvent(slot3_1)

		for slot3, slot4 in pairs(slot0_1.cards) do
			slot4:UpdateRequest(slot4.slot)
		end

		slot0_1:UpdateOnekeyBtns()
	end)
end

slot0_0.OnUseTicketDone = function(slot0, slot1)
	local slot3
	if slot1.type == IslandUseTicketCommand.TYPES.SHIP_ORDER then
		slot2 = slot1.id
		slot3 = nil

		for slot7, slot8 in pairs(slot0.cards) do
			if slot8.slot.id == slot2 then
				slot3 = slot8

				break
			end
		end

		if not slot3 then
			return
		end

		slot3:Flush(slot3.slot, slot0.mode)
	end

	slot0:UpdateOnekeyBtns()
end

slot0_0.OnShow = function(slot0)
	slot0.mode = slot0_0.MODE_REQUEST_VIEW
	slot0.canvasGroup.blocksRaycasts = true

	slot0:FlushSlots()
	slot0:UnlockFirstSlot()
end

slot0_0.UnlockFirstSlot = function(slot0)
	local slot1
	slot1 = slot0.displays[1]

	if slot1 and slot1:IsLock() and slot1:GetUnlockGold().count <= 0 then
		for slot5, slot6 in pairs(slot0.cards) do
			if slot6.slot.id == slot1.id then
				target = slot6

				break
			end
		end

		if target then
			triggerButton(target.lockTr)
		end
	end
end

slot0_0.SwitchMode = function(slot0, slot1)
	slot0.mode = slot1 and slot0_0.MODE_AWARD_VIEW or slot0_0.MODE_REQUEST_VIEW

	for slot5, slot6 in pairs(slot0.cards) do
		slot6:SwitchMode(slot6.slot, slot0.mode)
	end

	slot0:ClearSelected()
	slot0.uilistAniamtion:Stop()
	slot0.uilistAniamtion:Play("anim_island_shiporder_list")
end

slot0_0.GetDisplays = function(slot0, ...)
	local slot3
	slot3 = {}

	for slot7, slot8 in pairs(getProxy(IslandProxy):GetIsland():GetOrderAgency():GetShipSlotList()) do
		table.insert(slot3, slot8)
	end

	return slot3
end

slot0_0.FlushSlots = function(slot0_1)
	slot0_1.displays = slot0_1:GetDisplays()

	table.sort(slot0_1.displays, function (slot0, slot1)
		return slot0:GetUnlockLevel() < slot1:GetUnlockLevel()
	end)
	slot0_1.uiSlots:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			print(slot0_1.displays[slot1 + 1].finishCnt, slot0_1.displays[slot1 + 1].nextRefreshFinishCntTime <= pg.TimeMgr.GetInstance():GetServerTime())
			slot0_1:UpdateSlot(slot0_1.displays[slot1 + 1], slot2)
		end
	end)
	slot0_1.uiSlots:align(#slot0_1.displays)
	slot0_1:UpdateOnekeyBtns()
end

slot0_0.UpdateOnekeyBtns = function(slot0_1)
	slot0_1.onekeySlots:make(function (slot0, slot1, slot2)
		local slot3, slot5
		if slot0 == UIItemList.EventUpdate then
			local slot4_2
			slot3 = slot2:Find("btn")
			slot4_2 = slot0_1.displays[slot1 + 1]

			setActive(slot3, slot4_2:IsWaiting() and not slot4_2:IsEmpty())

			slot5 = slot4_2:IsWaiting() and not slot4_2:GetOrder():AnyCanLoadUp() or not slot4_2:CanTransport()

			setGray(slot3, slot5, true)

			if not slot5 then
				onButton(slot0_1, slot3, function ()
					if slot4_2:IsEmpty() then
						return
					end

					slot0_1:emit(IslandMediator.SUBMIT_SHIP_ORDER_ITME_ONEKEY, slot4_2.id)
				end, SFX_PANEL)
			else
				removeOnButton(slot3)
			end
		end
	end)
	slot0_1.onekeySlots:align(#slot0_1.displays)
end

slot0_0.UpdateSlot = function(slot0_1, slot1, slot2)
	local slot3_1
	slot3_1 = slot0_1.cards[slot2]
	slot3_1 = slot3_1 or IslandShipOrderCard.New(slot2, slot0_1)

	slot3_1:Flush(slot1, slot0_1.mode)
	onButton(slot0_1, slot3_1.getBtn, function ()
		slot0_1:emit(IslandMediator.GET_SHIP_ORDER_AWARD, slot3_1.slot.id)
	end, SFX_PANEL)
	onButton(slot0_1, slot3_1.lockTr, function ()
		slot0_1:emit(IslandMediator.UNLOKC_SHIP_ORDER, slot3_1.slot.id)
	end, SFX_PANEL)
	onButton(slot0_1, slot3_1.loadingRequest, function ()
		slot0_1:OpenPage(IslandTicketUsePage, IslandUseTicketCommand.TYPES.SHIP_ORDER, slot3_1.slot.id)
	end, SFX_PANEL)
	onButton(slot0_1, slot3_1.exchangeBtn, function ()
		slot0_1:OpenPage(IslandShipOrderDelegatePage, slot3_1.slot.id)
	end, SFX_PANEL)
	onButton(slot0_1, slot3_1.emptyTr, function ()
		slot0_1:OpenPage(IslandShipOrderDelegatePage, slot3_1.slot.id)
	end, SFX_PANEL)
	onNextTick(function ()
		slot0_1:RegisterCardEvent(slot3_1)
	end)

	slot0_1.cards[slot2] = slot3_1
end

slot0_0.CheckSelected = function(slot0, slot1)
	if slot0.loadUpItem == slot1 then
		slot0:ClearSelected()

		return false
	end

	return true
end

slot0_0.RegisterCardEvent = function(slot0_1, slot1_1)
	local slot2
	slot2 = slot1_1.uiRequestList

	slot2:each(function (slot0_2, slot1_2)
		onButton(slot0_1, slot1_2, function ()
			if not slot1_1.slot:IsWaiting() then
				return
			end

			if slot1_1.slot:GetOrder():ItemIsSubmited(slot0_2 + 1) then
				return
			end

			if not slot0_1:CheckSelected(slot1_2) then
				return
			end

			slot0_1:ClearSelected()
			setActive(slot1_2:Find("loaded_1"), true)
			slot0_1:LoadUpItem(slot1_1, slot0_2 + 1, slot1_2)
		end, SFX_PANEL)
	end)
end

slot0_0.ClearSelected = function(slot0)
	if slot0.loadUpItem then
		setActive(slot0.loadUpItem:Find("loaded_1"), false)
	end

	slot0.loadUpItem = nil

	if slot0.loadUpPage and slot0.loadUpPage:GetLoaded() and slot0.loadUpPage:isShowing() then
		slot0.loadUpPage:Hide()
	end
end

slot0_0.LoadUpItem = function(slot0, slot1, slot2, slot3)
	slot4 = slot0._tf:InverseTransformPoint(slot3:Find("loaded_1").position)

	slot0.loadUpPage:ExecuteAction("Show", Vector3(slot4.x, slot4.y, 0), slot1.slot, slot2)

	slot0.loadUpItem = slot3
end

slot0_0.OnHide = function(slot0)
	slot0:ClearSelected()

	if slot0.loadUpPage then
		slot0.loadUpPage:Destroy()
		slot0.loadUpPage:Reset()
	end
end

slot0_0.OnDestroy = function(slot0)
	for slot4, slot5 in pairs(slot0.cards) do
		slot5:Dispose()
	end

	slot0.cards = {}

	if slot0.loadUpPage then
		slot0.loadUpPage:Destroy()

		slot0.loadUpPage = nil
	end
end

return slot0_0

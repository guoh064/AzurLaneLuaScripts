slot0 = class("IslandTicketUsePage", import("...base.IslandBasePage"))

slot0.getUIName = function(slot0)
	return "IslandTicketUseUI"
end

slot0.OnLoaded = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = slot0_1._tf
	slot1 = slot1:Find("window/time_panel")

	setText(slot1:Find("left/Text"), i18n("island_ticket_remain_time"))

	slot0_1.remainTimeTF = slot1:Find("left/time")
	slot0_1.progressSliderTF = slot1:Find("right/progress")
	slot0_1.progressUpSliderTF = slot1:Find("right/progress_up")
	slot0_1.reduceTimeTF = slot1:Find("right/Text")
	slot2 = slot0_1._tf
	slot0_1.formulaNumTF = slot2:Find("window/Text")
	slot2 = slot0_1._tf
	slot0_1.viewBtn = slot2:Find("window/view")
	slot3 = slot0_1.viewBtn

	setText(slot3:Find("Text"), i18n("island_ticket_view"))

	slot2 = slot0_1._tf
	slot0_1.autoBtn = slot2:Find("window/auto")
	slot3 = slot0_1.autoBtn

	setText(slot3:Find("Text"), i18n("island_ticket_auto_select"))

	slot2 = slot0_1._tf
	slot0_1.useBtn = slot2:Find("window/use")
	slot3 = slot0_1.useBtn

	setText(slot3:Find("Text"), i18n("island_ticket_use"))

	slot2 = slot0_1._tf
	slot2 = slot2:Find("window/scrollrect")
	slot0_1.scrollRect = slot2:GetComponent("LScrollRect")

	slot0_1.scrollRect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1.scrollRect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end
end

slot0.OnInit = function(slot0_1)
	local slot3
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("window/help"), function ()
		slot0_1:ShowMsgBox({
			type = IslandMsgBox.TYPE_WHITOUT_BTN,
			content = i18n("island_helpbtn_speedup")
		})
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("window/close"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("mask"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.viewBtn, function ()
		slot0_1:OpenPage(IslandTicketStoragePage)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.viewBtn, function ()
		slot0_1:OpenPage(IslandTicketStoragePage)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.autoBtn, function ()
		slot0_1:AutoSelect()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.useBtn, function ()
		slot0_1:UseTickets()
	end, SFX_PANEL)

	slot0_1.cards = {}
	slot0_1.displayGroups = underscore.keys(pg.island_speedup_ticket.get_id_list_by_speedup_time)

	table.sort(slot0_1.displayGroups)
end

slot0.OnInitItem = function(slot0_1, slot1)
	local slot2
	slot2 = IslandTicketGroupCard.New(slot1)
	slot0_1.cards[slot1] = slot2

	onButton(slot0_1, slot2.shopBtn, function ()
		if not IslandMainBtnTipHelper.IsUnlock("shop") then
			pg.TipsMgr.GetInstance():ShowTips(i18n("island_shop_lock_tip"))

			return
		end

		slot0_1:OpenPage(IslandShopPage, unpack(pg.island_set.island_ticket_shopid.key_value_varchar))
	end, SFX_PANEL)
end

slot0.OnUpdateItem = function(slot0_1, slot1, slot2)
	local slot6, slot7, slot3_1, slot4_1, slot5_1
	slot3_1 = slot0_1.cards[slot2]

	if not slot3_1 then
		slot0_1:OnInitItem(slot2)

		slot3_1 = slot0_1.cards[slot2]
	end

	slot4_1 = function(slot0, slot1)
		slot0_1.selCounts[slot0] = slot1

		slot3_1:UpdateSelCnt(slot0_1.selCounts[slot0])
		slot0_1:UpdataSelected()
		slot0_1:SetOverflowFlag()
	end

	slot5_1 = slot1 + 1

	onButton(slot0_1, slot3_1._go, function ()
		local slot0
		if slot0_1.overflowFlag then
			return
		end

		slot0 = slot0_1.selCounts[slot5_1] + 1

		if slot0_1.allCounts[slot5_1] < slot0 then
			return
		end

		slot4_1(slot5_1, slot0)
	end, SFX_PANEL)
	onButton(slot0_1, slot3_1.reduceBtn, function ()
		local slot0
		slot0 = slot0_1.selCounts[slot5_1] - 1

		if slot0 < 0 then
			return
		end

		slot4_1(slot5_1, slot0)
	end, SFX_PANEL)
	onInputEndEdit(slot0_1, slot3_1.countInput, function (slot0)
		local slot1
		slot1 = 0

		if not slot0 or slot0 == "" or not tonumber(slot0) then
			slot1 = 0
		end

		slot1 = math.min(math.max(0, tonumber(slot0)), slot0_1.allCounts[slot5_1])

		if slot0_1.selCounts[slot5_1] < slot1 and slot0_1.overflowFlag then
			return
		end

		slot4_1(slot5_1, slot1)
	end)

	slot6 = slot0_1.displayGroups[slot5_1]
	slot7 = slot0_1.displayDic[slot6]

	if slot7 then
		slot3_1:Update(slot6, slot7, slot0_1.allCounts[slot5_1], slot0_1.selCounts[slot5_1])
	end
end

slot0.SetOverflowFlag = function(slot0)
	slot0.overflowFlag = slot0.endTime - slot0.timeMgr:GetServerTime() - slot0.reduceTime <= 0
end

slot0.AddListeners = function(slot0)
	slot0:AddListener(GAME.ISLAND_REMOVE_EXPIRED_TICKET_DONE, slot0.Flush)
	slot0:AddListener(GAME.ISLAND_USE_TICKET_DONE, slot0.Flush)
	slot0:AddListener(GAME.ISLAND_SHOP_OP_DONE, slot0.Flush)
end

slot0.RemoveListeners = function(slot0)
	slot0:RemoveListener(GAME.ISLAND_REMOVE_EXPIRED_TICKET_DONE, slot0.Flush)
	slot0:RemoveListener(GAME.ISLAND_USE_TICKET_DONE, slot0.Flush)
	slot0:RemoveListener(GAME.ISLAND_SHOP_OP_DONE, slot0.Flush)
end

slot0.OnShow = function(slot0, slot1, slot2)
	slot0:BlurPanel()

	slot0.type = slot1
	slot0.id = slot2
	slot0.timeMgr = pg.TimeMgr.GetInstance()

	slot0:Flush()
end

slot0.Flush = function(slot0)
	slot0:SetSystemData()
	slot0:SetTicketsData()
	slot0.scrollRect:SetTotalCount(#slot0.displayGroups, -1)
	slot0:UpdataSelected()
	slot0:StopTimer()
	slot0:StartTimer()

	slot0.overflowFlag = false
end

slot0.SetSystemData = function(slot0_1)
	slot0_1.allTime = 0
	slot0_1.endTime = 0

	switch(slot0_1.type, {
		[IslandUseTicketCommand.TYPES.ORDER_CD] = function ()
			local slot0
			slot0 = getProxy(IslandProxy):GetIsland():GetOrderAgency():GetSlot(slot0_1.id)

			if not slot0 then
				return
			end

			slot0_1.endTime = slot0:GetCanSubmitTime()
			slot0_1.allTime = slot0:GetTotalTime()
		end,
		[IslandUseTicketCommand.TYPES.SHIP_ORDER] = function ()
			local slot0
			slot0 = getProxy(IslandProxy):GetIsland():GetOrderAgency():GetShipOrderSlot(slot0_1.id)

			if not slot0 then
				return
			end

			slot0_1.endTime = slot0:GetEndTime()
			slot0_1.allTime = slot0:GetNeedTime()
		end,
		[IslandUseTicketCommand.TYPES.MANAGE] = function ()
			local slot0
			slot0 = getProxy(IslandProxy):GetIsland():GetManageAgency():GetRestaurant(slot0_1.id)

			if not slot0 then
				return
			end

			slot0_1.endTime = slot0:GetEndTime()
			slot0_1.allTime = slot0:getConfig("opening_time")
		end,
		[IslandUseTicketCommand.TYPES.APPOINT] = function ()
			slot0_1.appointRoleData = getProxy(IslandProxy):GetIsland():GetBuildingAgency():GetBuilding(pg.island_production_slot[slot0_1.id].place):GetDelegationSlotData(slot0_1.id):GetSlotRoleData()

			if not slot0_1.appointRoleData then
				return
			end

			slot0_1.endTime = slot0_1.appointRoleData:GetFinishTime()
			slot0_1.allTime = slot0_1.appointRoleData:GetAllTime()
		end,
		[IslandUseTicketCommand.TYPES.SHIP_ORDER_RELOAD] = function ()
			slot0_1.endTime = getProxy(IslandProxy):GetIsland():GetOrderAgency():GetNextManualReloadDelegateTime()
			slot0_1.allTime = pg.island_set.island_shiporder_refresh_cd.key_value_int
		end
	}, function ()
		assert(false, "no ticket use type: " .. slot0_1.type)
	end)
end

slot0.SetTicketsData = function(slot0)
	local slot7, slot8
	slot0.ticketAgency = getProxy(IslandProxy):GetIsland():GetTicketAgency()
	slot0.displayDic = {}

	for slot5, slot6 in pairs(slot0.ticketAgency:GetTicketData()) do
		slot7 = underscore.values(slot6)

		if #slot7 > 0 then
			slot8 = slot7[1]:GetTime()

			if not slot0.displayDic[slot8] then
				slot0.displayDic[slot8] = {}
			end

			slot0.displayDic[slot8] = table.mergeArray(slot0.displayDic[slot8], slot7)
		end
	end

	for slot5, slot6 in pairs(slot0.displayDic) do
		table.sort(slot6, CompareFuncs({
			function (slot0)
				return slot0:IsForever() and 1 or 0
			end,
			function (slot0)
				return slot0:GetEndTime()
			end,
			function (slot0)
				return slot0.id
			end
		}))
	end

	slot0.allCounts = {}
	slot0.selCounts = {}

	for slot5, slot6 in ipairs(slot0.displayGroups) do
		if not slot0.displayDic[slot6] then
			slot0.displayDic[slot6] = {}
		end

		table.insert(slot0.allCounts, underscore.reduce(slot0.displayDic[slot6], 0, function (slot0, slot1)
			return slot0 + slot1:GetCount()
		end))
		table.insert(slot0.selCounts, 0)
	end

	slot0.reduceTime = 0
end

slot0.UpdateSliderUI = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot0.timeMgr:GetServerTime()
	slot2 = slot0.endTime - slot1
	slot3 = slot2 - slot0.reduceTime

	if slot3 > 0 then
		setText(slot0.remainTimeTF, slot0.timeMgr:DescCDTime(slot3))
	else
		setText(slot0.remainTimeTF, i18n("island_ticket_finished"))
	end

	setText(slot0.reduceTimeTF, "-" .. slot0.timeMgr:DescCDTime(slot0.reduceTime))
	setSlider(slot0.progressSliderTF, 0, 1, 1 - slot2 / slot0.allTime)
	setSlider(slot0.progressUpSliderTF, 0, 1, 1 - (slot2 - slot0.reduceTime) / slot0.allTime)

	slot4 = slot0.type == IslandUseTicketCommand.TYPES.APPOINT

	setActive(slot0.formulaNumTF, slot4)

	if slot4 and slot0.appointRoleData then
		setText(slot0.formulaNumTF, i18n("island_ticket_completed_quantity", slot0.appointRoleData:GetCountByTimestamp(slot1 + slot0.reduceTime)))
	end
end

slot0.UpdateReduceTime = function(slot0)
	slot0.reduceTime = 0

	for slot4, slot5 in ipairs(slot0.selCounts) do
		slot0.reduceTime = slot0.reduceTime + slot0.displayGroups[slot4] * slot5
	end
end

slot0.UpdataSelected = function(slot0)
	slot0:UpdateReduceTime()
	slot0:UpdateSliderUI()

	slot1 = underscore.any(slot0.selCounts, function (slot0)
		return slot0 > 0
	end)

	setGray(slot0.useBtn, not slot1, true)
	setButtonEnabled(slot0.useBtn, slot1)
end

slot0._SelectTickets = function(slot0)
	slot1 = slot0.endTime - slot0.timeMgr:GetServerTime()
	slot2 = 0
	slot0.selCounts = {}

	for slot6, slot7 in ipairs(slot0.displayGroups) do
		table.insert(slot0.selCounts, 0)
	end

	for slot6, slot7 in ipairs(slot0.displayGroups) do
		for slot12, slot13 in ipairs(slot0.displayDic[slot7]) do
			for slot17 = 1, slot13:GetCount() do
				if slot1 <= slot2 + slot13:GetTime() then
					return
				end

				slot0.selCounts[slot6] = slot0.selCounts[slot6] + 1
			end
		end
	end
end

slot0.AutoSelect = function(slot0)
	slot0:_SelectTickets()
	slot0:UpdataSelected()
	slot0.scrollRect:SetTotalCount(#slot0.displayGroups, -1)
end

slot0.GetSelectedTickets = function(slot0)
	local slot1, slot9, slot15
	slot1 = {}

	for slot5, slot6 in ipairs(slot0.selCounts) do
		slot9 = 0

		for slot13, slot14 in ipairs(slot0.displayDic[slot0.displayGroups[slot5]]) do
			slot15 = slot6 - slot9

			if slot15 <= slot14:GetCount() then
				table.insert(slot1, IslandTicket.New(slot14.id, slot14.endTime, slot15))

				break
			else
				table.insert(slot1, IslandTicket.New(slot14.id, slot14.endTime, slot14:GetCount()))

				slot9 = slot9 + slot14:GetCount()
			end
		end
	end

	return underscore.select(slot1, function (slot0)
		return slot0:GetCount() > 0
	end)
end

slot0.UseTickets = function(slot0_1)
	seriesAsync({
		function (slot0)
			if slot0_1.endTime - slot0_1.timeMgr:GetServerTime() <= 0 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("island_ticket_finished"))
			else
				slot0()
			end
		end,
		function (slot0)
			if slot0_1.endTime - slot0_1.timeMgr:GetServerTime() < slot0_1.reduceTime then
				slot0_1:ShowMsgBox({
					type = IslandMsgBox.TYPE_COMMON,
					content = i18n("island_sure_ticket_overflow"),
					onYes = slot0
				})
			else
				slot0()
			end
		end
	}, function ()
		slot0_1:emit(IslandMediator.USE_TICKETS, slot0_1.type, slot0_1.id, slot0_1:GetSelectedTickets())
	end)
end

slot0.StartTimer = function(slot0_1)
	slot0_1.timer = Timer.New(function ()
		slot0_1:UpdateTimer()
	end, 1, -1)

	slot0_1.timer:Start()
	slot0_1:UpdateTimer()
end

slot0.UpdateTimer = function(slot0)
	slot0:UpdateSliderUI()
end

slot0.StopTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0.OnHide = function(slot0)
	slot0:UnBlurPanel()
	slot0:StopTimer()
end

slot0.OnDisable = function(slot0)
	slot0:OnHide()
end

slot0.OnDestroy = function(slot0)
	slot0:OnHide()
	ClearLScrollrect(slot0.scrollRect)

	for slot4, slot5 in pairs(slot0.cards) do
		slot5:Dispose()
	end

	slot0.cards = {}
end

return slot0

local slot0_0
slot0_0 = class("IslandUseTicketCommand", pm.SimpleCommand)
slot0_0.TYPES = {
	SHIP_ORDER = 2,
	MANAGE = 3,
	SHIP_ORDER_RELOAD = 5,
	ORDER_CD = 1,
	APPOINT = 4
}

slot0_0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot5, slot7, slot8, slot6_1
	slot2 = slot1:getBody()
	slot3 = slot2.type
	slot4 = slot2.id
	slot5 = slot2.tickets
	slot6_1 = underscore.select(slot5, function (slot0)
		return slot0:IsExpired()
	end)

	if #slot6_1 > 0 then
		slot7 = function()
			slot0_1:sendNotification(GAME.ISLAND_REMOVE_EXPIRED_TICKET, {
				tickets = slot6_1
			})
		end

		slot8 = pg.NewStyleMsgboxMgr.GetInstance()

		slot8:Show(pg.NewStyleMsgboxMgr.TYPE_COMMON_MSGBOX, {
			contentText = i18n("island_ticket_expiration_tip2"),
			onClose = slot7,
			btnList = {
				{
					type = pg.NewStyleMsgboxMgr.BUTTON_TYPE.confirm,
					name = i18n("msgbox_text_confirm"),
					func = slot7,
					sound = SFX_CONFIRM
				}
			}
		})

		return
	end

	slot7 = {}
	slot8 = 0

	for slot12, slot13 in ipairs(slot5) do
		table.insert(slot7, {
			key = {
				speed_id = slot13.id,
				end_time = slot13.endTime
			},
			num = slot13:GetCount()
		})

		slot8 = slot8 + slot13:GetTime() * slot13:GetCount()
	end

	if slot3 == slot0_0.TYPES.ORDER_CD or slot3 == slot0_0.TYPES.SHIP_ORDER or slot3 == slot0_0.TYPES.SHIP_ORDER_RELOAD or slot3 == slot0_0.TYPES.MANAGE then
		slot0_1:Send(slot3, slot4, slot7, slot8)
	elseif slot3 == slot0_0.TYPES.APPOINT then
		slot0_1:SendForAppoint(slot4, slot7, slot8)
	else
		assert(false, "undefined type: " .. slot3)
	end
end

slot0_0.Send = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1)
	local slot5
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(21423, {
		type = slot1_1,
		target_id = slot2_1,
		tickets = slot3_1
	}, 21424, function (slot0)
		local slot1, slot5
		if slot0.result == 0 then
			slot5 = function()
				getProxy(IslandProxy):GetIsland():GetOrderAgency():ReduceNextManualReloadDelegateTime(slot4_1)
			end

			switch(slot1_1, {
				[slot0_0.TYPES.ORDER_CD] = function ()
					getProxy(IslandProxy):GetIsland():GetOrderAgency():GetSlot(slot2_1):AddReduceTime(slot4_1)
				end,
				[slot0_0.TYPES.SHIP_ORDER] = function ()
					getProxy(IslandProxy):GetIsland():GetOrderAgency():GetShipOrderSlot(slot2_1):AddReduceTime(slot4_1)
				end,
				[slot0_0.TYPES.MANAGE] = function ()
					getProxy(IslandProxy):GetIsland():GetManageAgency():GetRestaurant(slot2_1):UpdateEndTime(slot4_1)
				end,
				[slot0_0.TYPES.SHIP_ORDER_RELOAD] = slot5
			})

			slot1 = getProxy(IslandProxy):GetIsland():GetTicketAgency()

			for slot5, slot6 in ipairs(slot3_1) do
				slot1:ReduceTicket(slot6.key.speed_id, slot6.key.end_time, slot6.num)
			end

			pg.TipsMgr.GetInstance():ShowTips(i18n("island_use_ticket_success"))
			slot0_1:sendNotification(GAME.ISLAND_USE_TICKET_DONE, {
				type = slot1_1,
				id = slot2_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

slot0_0.SendForAppoint = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(21427, {
		area_id = slot1_1,
		tickets = slot2_1
	}, 21428, function (slot0)
		local slot1, slot5, slot7
		if slot0.result == 0 then
			slot1 = getProxy(IslandProxy):GetIsland()
			slot5 = slot1:GetBuildingAgency():GetBuilding(pg.island_production_slot[slot1_1].place):GetDelegationSlotData(slot1_1):GetSlotRoleData()

			slot5:AddSpeedTime(slot3_1)
			slot5:SetCostList(slot0.time_list)
			slot1:GetCharacterAgency():GetShipById(slot5.ship_id):UpdateEnergyBeginRecoverTime(slot5:GetFinishTime())

			slot7 = slot1:GetTicketAgency()

			for slot11, slot12 in ipairs(slot2_1) do
				slot7:ReduceTicket(slot12.key.speed_id, slot12.key.end_time, slot12.num)
			end

			pg.TipsMgr.GetInstance():ShowTips(i18n("island_use_ticket_success"))
			slot0_1:sendNotification(GAME.ISLAND_USE_TICKET_DONE, {
				type = slot0_0.TYPES.APPOINT,
				id = slot1_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0_0

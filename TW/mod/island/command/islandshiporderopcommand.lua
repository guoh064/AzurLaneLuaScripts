slot0 = class("IslandShipOrderOpCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot3, slot7
	slot2 = slot1:getBody()
	slot3 = slot2.op
	slot5 = slot2.index
	slot7 = getProxy(IslandProxy):GetIsland():GetOrderAgency():GetShipOrderSlot(slot2.slotId)

	if not slot7 then
		return
	end

	if slot3 == IslandShipOrder.OP_TYPE_UNLOCK then
		slot0:HandleUnlock(slot7)
	elseif slot3 == IslandShipOrder.OP_TYPE_GET_AWARD then
		slot0:HandleGetAward(slot7)
	elseif slot3 == IslandShipOrder.OP_TYPE_LOADUP then
		slot0:HandleLoadUp(slot7, slot5)
	elseif slot3 == IslandShipOrder.OP_TYPE_LOADUP_ALL then
		slot0:HandleLoadUpAll(slot7)
	end
end

slot0.HandleUnlock = function(slot0_1, slot1_1)
	local slot4, slot3_1
	if not slot1_1:IsLock() then
		return
	end

	if not slot1_1:CanUnlock() then
		return
	end

	slot3_1 = Drop.New(slot1_1:GetUnlockGold())

	if slot3_1:getOwnedCount() < slot3_1.count then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

		return
	end

	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(21408, {
		type = IslandShipOrder.OP_TYPE_UNLOCK,
		ship_slot_id = slot1_1.id
	}, 21409, function (slot0)
		local slot1, slot2, slot3
		if slot0.result == 0 then
			slot1 = IslandDropHelper.AddItems(slot0)

			slot0_1:sendNotification(GAME.CONSUME_ITEM, slot3_1)
			slot1_1:Init(slot0.slot, true)

			slot2 = slot0.appoint_list

			if slot2 and #slot2 > 0 then
				slot3 = {}

				for slot7, slot8 in ipairs(slot0.appoint_list) do
					slot3[slot8.id] = IslandShipOrderDelegateSlot.New(slot8)
				end

				getProxy(IslandProxy):GetIsland():GetOrderAgency():AddDelegateSlotList(slot3)
			end

			slot0_1:sendNotification(GAME.ISLAND_SHIP_ORDER_OP_DONE, {
				op = IslandShipOrder.OP_TYPE_UNLOCK,
				dropData = slot1,
				id = slot1_1.id
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

slot0.HandleGetAward = function(slot0_1, slot1_1)
	local slot2
	if not slot1_1:IsFinished() then
		return
	end

	slot2 = pg.ConnectionMgr.GetInstance()

	slot2:Send(21408, {
		type = IslandShipOrder.OP_TYPE_GET_AWARD,
		ship_slot_id = slot1_1.id
	}, 21409, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = IslandDropHelper.AddItems(slot0)

			slot1_1:Init(slot0.slot)
			slot0_1:sendNotification(GAME.ISLAND_SHIP_ORDER_OP_DONE, {
				op = IslandShipOrder.OP_TYPE_GET_AWARD,
				dropData = slot1,
				id = slot1_1.id
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

slot0.HandleLoadUpAll = function(slot0_1, slot1_1)
	local slot4, slot7, slot12, slot13, slot14, slot2_1, slot3_1, slot5_1, slot6_1
	if not slot1_1:CanTransport() then
		return
	end

	slot2_1 = slot1_1:GetOrder()
	slot3_1 = 0
	slot4 = {}
	slot5_1 = {}
	slot6_1 = {}

	for slot10, slot11 in ipairs(slot2_1.consumeList) do
		slot12 = slot2_1:GetComsume(slot10)
		slot13 = Drop.New(slot12)
		slot14 = slot2_1:GetConsumeAwards(slot10)

		if not slot2_1:ItemIsSubmited(slot10) and slot13.count <= slot13:getOwnedCount() then
			slot3_1 = slot3_1 + slot14[2].count

			table.insert(slot4, slot12.id)
			table.insert(slot5_1, slot10)
			table.insert(slot6_1, slot13)
		end
	end

	if #slot5_1 <= 0 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

		return
	end

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(21416, {
		ship_slot_id = slot1_1.id,
		item_id = slot4
	}, 21417, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			slot1 = IslandDropHelper.AddItems(slot0, slot3_1)

			for slot5, slot6 in ipairs(slot6_1) do
				slot0_1:sendNotification(GAME.CONSUME_ITEM, slot6)
			end

			for slot5, slot6 in ipairs(slot5_1) do
				slot2_1:MarkLoadUp(slot6)
			end

			slot2 = slot2_1:IsLoadUpAll()

			if slot2 and slot0.get_time then
				slot1_1:Submit(slot0.get_time)
			end

			slot0_1:sendNotification(GAME.ISLAND_SHIP_ORDER_OP_DONE, {
				isLoadUpAll = slot2,
				op = IslandShipOrder.OP_TYPE_LOADUP,
				dropData = slot1,
				id = slot1_1.id
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

slot0.HandleLoadUp = function(slot0_1, slot1_1, slot2_1)
	local slot4, slot6, slot8, slot3_1, slot5_1, slot7_1
	if not slot1_1:CanTransport() then
		return
	end

	slot3_1 = slot1_1:GetOrder()
	slot4 = slot3_1:GetComsume(slot2_1)
	slot5_1 = Drop.New(slot4)
	slot6 = slot3_1:GetConsumeAwards(slot2_1)

	if slot5_1:getOwnedCount() < slot5_1.count then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

		return
	end

	slot7_1 = slot6[2]
	slot8 = pg.ConnectionMgr.GetInstance()

	slot8:Send(21416, {
		ship_slot_id = slot1_1.id,
		item_id = {
			slot4.id
		}
	}, 21417, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			slot1 = IslandDropHelper.AddItems(slot0, slot7_1.count)

			slot0_1:sendNotification(GAME.CONSUME_ITEM, slot5_1)
			slot3_1:MarkLoadUp(slot2_1)

			slot2 = slot3_1:IsLoadUpAll()

			if slot2 and slot0.get_time then
				slot1_1:Submit(slot0.get_time)
			end

			slot0_1:sendNotification(GAME.ISLAND_SHIP_ORDER_OP_DONE, {
				isLoadUpAll = slot2,
				op = IslandShipOrder.OP_TYPE_LOADUP,
				dropData = slot1,
				id = slot1_1.id
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0

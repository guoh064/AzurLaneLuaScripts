slot0 = class("IslandSubmitOrderCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot5
	slot5 = getProxy(IslandProxy):GetIsland():GetOrderAgency():GetSlot(slot1:getBody().slotId)

	if not slot5:CanSubmit() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

		return
	end

	if slot5:GetOrder():IsUrgency() then
		slot0:HandleUrgencyOrder(slot5)
	elseif slot5:GetOrder():IsFirm() then
		slot0:HandleFirmOrder(slot5)
	else
		slot0:HandleCommonOrder(slot5)
	end
end

slot0.HandleUrgencyOrder = function(slot0_1, slot1_1)
	local slot3, slot2_1
	slot2_1 = getProxy(IslandProxy)
	slot2_1 = slot2_1:GetIsland()
	slot2_1 = slot2_1:GetOrderAgency()
	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(21405, {
		slot_id = slot1_1.id
	}, 21406, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = slot0_1:HandleDrops(slot1_1)

			slot0_1:HandleConsume(slot1_1)
			slot2_1:RemoveSlot(slot1_1.id)
			slot2_1:IncUrgencyFinishCnt()
			slot2_1:RecordNextCanSubmitTime()
			slot2_1:AddExp(slot1_1:GetOrder():GetExpValue())
			slot0_1:sendNotification(GAME.ISLAND_SUBMIT_ORDER_DONE, {
				dropData = slot1,
				slotId = slot1_1.id
			})
			pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildIslandSubmitOrder(IslandOrder.TYPE_URGENCY, slot1_1.id))
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

slot0.HandleCommonOrder = function(slot0_1, slot1_1)
	local slot3, slot2_1
	slot2_1 = getProxy(IslandProxy)
	slot2_1 = slot2_1:GetIsland()
	slot2_1 = slot2_1:GetOrderAgency()
	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(21401, {
		slot_id = slot1_1.id
	}, 21402, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = slot0_1:HandleDrops(slot1_1)

			slot0_1:HandleConsume(slot1_1)

			if slot0.slot then
				slot1_1:Flush(slot0.slot)
			else
				slot2_1:RemoveSlot(slot1_1.id)
			end

			slot2_1:IncFinishCnt()
			slot2_1:RecordNextCanSubmitTime()
			slot2_1:AddExp(slot1_1:GetOrder():GetExpValue())
			slot0_1:sendNotification(GAME.ISLAND_SUBMIT_ORDER_DONE, {
				dropData = slot1,
				slotId = slot1_1.id
			})
			pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildIslandSubmitOrder(IslandOrder.TYPE_NORMAL, slot1_1.id))
			IslandTaskHelper.UpdateRuntimeTaskByTargetType(IslandTaskTargetType.ORDER_DAILY)
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

slot0.HandleFirmOrder = function(slot0_1, slot1_1)
	local slot3, slot2_1
	slot2_1 = getProxy(IslandProxy)
	slot2_1 = slot2_1:GetIsland()
	slot2_1 = slot2_1:GetOrderAgency()
	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(21414, {
		order_id = slot1_1.id
	}, 21415, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			slot1 = slot0_1:HandleDrops(slot1_1)

			slot0_1:HandleConsume(slot1_1)
			slot0_1:HandleFirmActivityOrder(slot1_1)
			slot2_1:RemoveSlot(slot1_1.id)
			slot2_1:RecordNextCanSubmitTime()

			slot2 = slot1_1:GetOrder()

			if not isa(slot2, IslandFirmActivityOrder) then
				slot2_1:AddExp(slot2:GetExpValue())
			end

			slot0_1:sendNotification(GAME.ISLAND_SUBMIT_ORDER_DONE, {
				dropData = slot1,
				slotId = slot1_1.id
			})
			pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildIslandSubmitOrder(IslandOrder.TYPE_FORM, slot1_1.id))
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

slot0.HandleDrops = function(slot0, slot1)
	slot3, slot4 = slot1:GetOrder():GetAwardItemAndExp()

	return IslandDropHelper.AddItems({
		drop_list = slot3
	}, slot4)
end

slot0.HandleConsume = function(slot0, slot1)
	for slot6, slot7 in ipairs(slot1:GetOrder():GetConsume()) do
		slot0:sendNotification(GAME.CONSUME_ITEM, slot7)
	end
end

slot0.HandleFirmActivityOrder = function(slot0, slot1)
	local slot2
	slot2 = slot1:GetOrder()

	if isa(slot2, IslandFirmActivityOrder) then
		if slot2:getConfig("next_order") == 0 then
			getProxy(IslandProxy):GetIsland():GetOrderAgency():AddFinishedActGroupId(slot2:GetActivityId(), slot2:GetGroupId())
		end

		IslandTaskHelper.UpdateRuntimeTaskByTargetType(IslandTaskTargetType.ACTIVITY_ORDER)
	end
end

return slot0

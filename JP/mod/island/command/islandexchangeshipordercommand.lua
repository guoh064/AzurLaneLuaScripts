slot0 = class("IslandExchangeShipOrderCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot8, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.id
	slot4_1 = slot2.delegateId
	slot5_1 = getProxy(IslandProxy):GetIsland():GetOrderAgency()
	slot6_1 = slot5_1:GetDelegateSlot(slot4_1)

	if not slot6_1 then
		return
	end

	slot7_1 = slot5_1:GetShipOrderSlot(slot3_1)

	if not slot7_1 then
		return
	end

	slot8 = pg.ConnectionMgr.GetInstance()

	slot8:Send(21431, {
		slot_id = slot3_1,
		appoint_id = slot4_1
	}, 21432, function (slot0)
		local slot1
		if slot0.result == 0 then
			if slot7_1:GetOrder():IsAnyLoadUp() then
				slot7_1:IncreaseFinishCnt()
			end

			slot7_1:FillDelegate(slot6_1)

			slot1 = IslandShipOrderDelegateSlot.New(slot0.appoint)

			slot5_1:RemoveDelegateSlot(slot4_1)
			slot5_1:AddDelegateSlot(slot1)
			slot0_1:sendNotification(GAME.ISLAND_EXCHANGE_SHIP_ORDER_DONE, {
				id = slot3_1,
				delegateId = slot4_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0

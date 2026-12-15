slot0 = class("IslandResetShipOrderCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot4, slot3_1
	slot2 = slot1:getBody()
	slot3_1 = getProxy(IslandProxy)
	slot3_1 = slot3_1:GetIsland()
	slot3_1 = slot3_1:GetOrderAgency()
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(21429, {
		slot_id = 0
	}, 21430, function (slot0)
		local slot1, slot2, slot3, slot7
		if slot0.result == 0 then
			slot3_1:UpdateNextManualReloadDelegateTime(slot0.next_time)

			slot1 = {}
			slot2 = ipairs
			slot3 = slot0.appoint_list or {}

			for slot5, slot6 in slot2(slot3) do
				slot7 = IslandShipOrderDelegateSlot.New(slot6)
				slot1[slot7.id] = slot7
			end

			slot3_1:AddDelegateSlotList(slot1)

			for slot6, slot7 in pairs(slot3_1:GetShipSlotList()) do
				if slot7:IsEmpty() then
					slot7:Reset()
				end
			end

			slot0_1:sendNotification(GAME.ISLAND_RESET_SHIP_ORDER_DONE)
		end
	end)
end

return slot0

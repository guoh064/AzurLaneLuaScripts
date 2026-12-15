local slot0_0
slot0_0 = class("IslandOpenRestaurantCommand", pm.SimpleCommand)
slot0_0.OPEN_RESTAURANT = "IslandOpenRestaurantCommand.OPEN_RESTAURANT"

slot0_0.execute = function(slot0_1, slot1)
	local slot6, slot2_1, slot3_1, slot4_1, slot5_1
	slot2_1 = slot1:getBody()
	slot3_1 = slot2_1.restId
	slot4_1 = {}

	for slot8, slot9 in pairs(slot2_1.ships) do
		table.insert(slot4_1, {
			post_id = slot8,
			ship_id = slot9
		})
	end

	slot5_1 = {}

	for slot9, slot10 in pairs(slot2_1.commodities) do
		table.insert(slot5_1, {
			food_id = slot9,
			num = slot10
		})
	end

	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(21418, {
		trade_id = slot3_1,
		post_list = slot4_1,
		food_list = slot5_1,
		presell = slot2_1.estimateData
	}, 21419, function (slot0)
		local slot1, slot2, slot3, slot4, slot5, slot11
		if slot0.result == 0 then
			slot1 = getProxy(IslandProxy):GetIsland()
			slot2 = slot1:GetInventoryAgency()

			for slot6, slot7 in ipairs(slot5_1) do
				slot2:RemoveItem(slot7.food_id, slot7.num)
			end

			slot3 = slot1:GetManageAgency():GetRestaurant(slot3_1)

			slot3:SetCommodities(slot0.trade_data.sell_list, slot0.trade_data.rest_list)
			slot3:SetAssistants(slot0.trade_data.post_list)

			slot4 = slot0.trade_data.end_time

			slot3:SetEndTime(slot4)
			slot3:ReduceRemainCnt()
			slot3:InitEstimateData(slot2_1.estimateData)

			slot5 = slot1:GetCharacterAgency()

			for slot9, slot10 in ipairs(slot0.ship_power) do
				slot11 = slot5:GetShipById(slot10.ship_id)

				slot11:UpdateEnergy(slot10.power)
				slot11:UpdateEnergyBeginRecoverTime(slot4)
				slot11:UpdateState(IslandShip.STATE_RESTAURANT, slot3_1)
			end

			slot1:DispatchEvent(slot0_0.OPEN_RESTAURANT, {
				restId = slot3_1,
				postList = slot4_1
			})
			slot0_1:sendNotification(GAME.ISLAND_OPEN_RESTAURANT_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0_0

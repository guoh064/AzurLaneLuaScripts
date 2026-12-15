slot0 = class("IslandCloseRestaurantCommand", pm.SimpleCommand)
slot0.CLOSE_RESTAURANT = "IslandCloseRestaurantCommand.CLOSE_RESTAURANT"

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.restId
	slot4_1 = slot2.isPost
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(21420, {
		trade_id = slot3_1
	}, 21421, function (slot0)
		local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12
		if slot0.result == 0 then
			slot1 = getProxy(IslandProxy):GetIsland():GetManageAgency():GetRestaurant(slot3_1)
			slot2 = slot0_1:WarpItemInfo(slot1)
			slot3 = slot0.event_add or 0
			slot4 = slot1:GetEventInfo()
			slot5 = slot4 ~= 0
			slot6 = slot1:GetSellCommondities()
			slot7 = slot1:GetRemainCommodities()
			slot8 = slot1:GetSales()
			slot9 = {}
			slot10 = 0

			for slot14, slot15 in ipairs(slot1:GetAssistants()) do
				slot10 = slot10 + 1

				if slot15.shipId ~= 0 then
					table.insert(slot9, slot15.shipId)
				end
			end

			slot11 = slot1:AddSales()

			slot1:SetCommodities({}, {})
			slot1:ClearAssistantShips()
			slot1:SetEndTime(0)
			pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildIslandCloseRest(slot4_1 and 1 or 0, slot0.drop_list))

			slot12 = IslandDropHelper.AddItems(slot0)

			slot0_1:sendNotification(GAME.ISLAND_CLOSE_RESTAURANT_DONE, {
				restId = slot3_1,
				saleList = slot6,
				remainList = slot7,
				isUpgrade = slot11,
				oldShipCnt = slot10,
				shipIds = slot9,
				oldSale = slot8,
				dropData = slot12,
				isSpEvent = slot5,
				spEventID = slot4,
				itemList = slot2,
				priceAdd = slot3
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

slot0.WarpItemInfo = function(slot0, slot1)
	local slot2, slot11
	slot2 = {}
	slot3, slot4 = slot1:GetEventInfo()
	slot5 = getProxy(IslandProxy):GetIsland():GetInventoryAgency()
	slot9 = "item_id"

	for slot9, slot10 in ipairs(slot1:getConfig(slot9)) do
		slot11 = slot5:GetItemById(slot10[1])

		if slot11 and slot4[slot11.id] then
			table.insert(slot2, slot11.id)
		end
	end

	return slot2
end

return slot0

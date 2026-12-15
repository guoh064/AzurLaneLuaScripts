slot0 = class("IslandGiveGiftCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.id
	slot4_1 = slot2.itemId
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(21613, {
		ship_id = slot3_1,
		gift_id = slot4_1
	}, 21614, function (slot0)
		local slot1, slot3, slot4, slot10
		if slot0.result == 0 then
			slot1 = IslandItem.StaticGetUsageArg(slot4_1)
			slot3 = getProxy(IslandProxy):GetIsland():GetCharacterAgency():GetShipById(slot3_1)
			slot4 = slot3:IsFavoriteGift(slot4_1) and IslandConst.GIFT_INDEX_FAVORITE or IslandConst.GIFT_INDEX_COMMON

			for slot8, slot9 in ipairs(slot1) do
				if slot4 == slot8 then
					slot10 = slot9[1]

					for slot15, slot16 in ipairs(slot9[2]) do
						slot3:AddStatus(IslandShipStatus.New({
							id = slot16,
							start_time = pg.TimeMgr.GetInstance():GetServerTime()
						}))
					end

					slot3:AddEnergy(slot10)
				end
			end

			getProxy(IslandProxy):GetIsland():GetInventoryAgency():RemoveItem(slot4_1, 1)
			slot0_1:sendNotification(GAME.ISLAND_GIVE_GIFT_DONE)
			pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildIslandShipGiveGift(slot3_1, slot4_1))
			pg.TipsMgr.GetInstance():ShowTips(i18n("island_give_gift_success"))
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0

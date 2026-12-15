slot0 = class("IslandSendRoleDressCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot6, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.ship_id
	slot4_1 = slot2.dress_id
	slot5 = getProxy(IslandProxy)
	slot5 = slot5:GetIsland()
	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(21615, {
		ship_id = slot3_1,
		dress_id = slot4_1
	}, 21616, function (slot0)
		local slot2
		if slot0.result == 0 then
			pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildIslandBindDress(slot3_1, slot4_1))

			slot2 = getProxy(IslandProxy):GetIsland():GetCharacterAgency()

			slot2:ReduceDressItem(slot4_1, 1)
			slot2:GetShipById(slot3_1):SetDressIdOwned(slot4_1)
			slot0_1:sendNotification(GAME.ISLAND_SEND_ROLE_DRESS_DONE, {
				dress_id = slot4_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0

slot0 = class("IslandShipAttrLimitUnlockCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot7, slot6_1
	slot3 = slot1:getBody().id
	slot6_1 = getProxy(IslandProxy):GetIsland():GetCharacterAgency():GetShipById(slot3)

	if not slot6_1 then
		return
	end

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(21603, {
		ship_id = slot3
	}, 21604, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = Clone(slot6_1)

			slot6_1:SetUnlockExtraAttLimit()
			slot0_1:sendNotification(GAME.ISLNAD_SHIP_ATTR_LIMIT_UNLOCK_DONE)
			pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildIslandShipAttrLimit(slot1, slot6_1))
		end
	end)
end

return slot0

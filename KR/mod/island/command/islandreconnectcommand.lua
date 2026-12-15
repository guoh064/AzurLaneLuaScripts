slot0 = class("IslandReconnectCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot4, slot3_1
	slot3_1 = slot1:getBody().islandId
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(21230, {
		island_id = slot3_1
	}, 21231, function (slot0)
		local slot3, slot4
		if slot0.result ~= 0 then
			if _IslandCore and _IslandCore:GetView().player and _IslandCore:GetView().player._tf then
				slot3, slot4 = _IslandCore:GetView().player:LastGroundedPosition()

				getProxy(IslandProxy):RecordTempPlayerPosition(_IslandCore:GetController().mapId, slot3, slot4)
			end

			if _IslandCore then
				pg.NewGuideMgr.GetInstance():Stop()
				pg.m02:sendNotification(GAME.ISLAND_ON_RECONNECT, {
					reconnect = true,
					id = slot3_1
				})
			end
		end
	end)
end

return slot0

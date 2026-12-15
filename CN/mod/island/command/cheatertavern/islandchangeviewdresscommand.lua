slot0 = class("IslandChangeViewDressCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.ship_id
	slot4_1 = slot2.game_type
	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(23029, {
		type = slot2.type,
		game_type = slot4_1,
		ship_id = slot3_1
	}, 23030, function (slot0)
		if slot0.result == 0 then
			getProxy(IslandProxy):GetIsland():GetCharacterAgency():SetMiniGameShipViewId(slot4_1, slot3_1)
			slot0_1:sendNotification(GAME.PLAY_ROOM_REFRESH_ROOM_INFO)
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0

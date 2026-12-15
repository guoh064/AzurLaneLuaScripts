slot0 = class("IslandSaveAgoraThemeCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot8, slot9, slot10, slot12, slot11_1
	slot2 = slot1:getBody()
	slot8 = AgoraCalc.EncodePlaced(slot2.themeData.updateList)
	slot9 = AgoraCalc.EncodeLayer(slot2.themeData.floorList)
	slot10 = AgoraCalc.EncodeLayer(slot2.themeData.tileList)
	slot11_1 = {
		id = slot2.themeData.id,
		name = slot2.themeData.name,
		placed_data = {
			placed_list = slot8,
			floor_data = slot9,
			tile_data = slot10
		}
	}
	slot12 = pg.ConnectionMgr.GetInstance()

	slot12:Send(21317, {
		theme = slot11_1
	}, 21318, function (slot0)
		if slot0.result == 0 then
			getProxy(IslandProxy):GetIsland():GetAgoraAgency():AddTheme(IslandTheme.New(slot11_1))
			slot0_1:sendNotification(GAME.ISLAND_SAVE_AGORA_THEME_DONE)
		end
	end)
end

return slot0

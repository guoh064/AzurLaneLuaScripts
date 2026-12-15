slot0 = class("IslandSetCardAchvsCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4, slot5, slot6, slot3_1
	slot3_1 = slot1:getBody().achvIds
	slot4 = {}
	slot5 = pg.island_achievement

	for slot9, slot10 in ipairs(slot3_1) do
		table.insert(slot4, slot5[slot10].group)
	end

	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(21338, {
		group_list = slot4
	}, 21339, function (slot0)
		if slot0.result == 0 then
			slot0_1:sendNotification(GAME.ISLAND_SET_CARD_ACHVS_DONE, {
				achvIds = slot3_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0

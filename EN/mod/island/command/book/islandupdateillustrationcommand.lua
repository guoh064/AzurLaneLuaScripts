slot0 = class("IslandUpdateIllustrationCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.type
	slot4_1 = slot2.linkId
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(21340, {
		type = slot3_1,
		cond_id = slot4_1
	}, 21341, function (slot0)
		if slot0.result == 0 then
			getProxy(IslandProxy):GetIsland():GetBookAgency():AddCanUnlock(slot3_1, slot4_1)
			slot0_1:sendNotification(GAME.ISLAND_UPDATE_ILLUSTRATION_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0

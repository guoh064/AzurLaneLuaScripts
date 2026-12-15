slot0 = class("IslandGiveCardLabelCommand ", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot4_1
	slot2 = slot1:getBody()
	slot4_1 = slot2.labelId
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(21336, {
		user_id = slot2.userId,
		label_id = slot4_1
	}, 21337, function (slot0)
		if slot0.result == 0 then
			slot0_1:sendNotification(GAME.ISLAND_GIVE_CARD_LABEL_DONE, {
				labelId = slot4_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0

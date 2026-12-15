slot0 = class("UnlockLoveLetterCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot6, slot3_1, slot4_1
	slot3_1 = slot1:getBody().id
	slot4_1 = pg.lover_letter_content[slot3_1]

	if not getProxy(LoveLetterProxy):GetGroupData(slot4_1.ship_group):CanUnlockLetter(slot3_1) then
		return
	end

	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(12400, {
		id = slot3_1
	}, 12401, function (slot0)
		if slot0.result == 0 then
			getProxy(LoveLetterProxy):UnlockLetter(slot4_1.ship_group, slot3_1)
			pg.m02:sendNotification(GAME.UNLOCK_LOVE_LETTER_DONE, {
				letterId = slot3_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0

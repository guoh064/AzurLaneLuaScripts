slot0 = class("RequestLoveLetterContentCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot5, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.id
	slot4_1 = slot2.callback
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(12410, {
		letter_id = slot3_1
	}, 12411, function (slot0)
		getProxy(LoveLetterProxy):RecordLoveLetterContent(slot3_1, string.gsub(slot0.content, "\\", ""))
		existCall(slot4_1)
		pg.m02:sendNotification(GAME.REQUEST_LOVE_LETTER_TEXT_DONE, {
			letterId = slot3_1
		})
	end)
end

return slot0

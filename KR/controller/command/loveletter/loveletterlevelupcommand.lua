slot0 = class("LoveLetterLevelUpCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot5, slot2_1, slot3_1
	slot2_1 = slot1:getBody()
	slot3_1 = slot2_1.groupId

	if not getProxy(LoveLetterProxy):GetGroupData(slot3_1):CanLevelUp() then
		return
	end

	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(12408, {
		group_id = slot3_1
	}, 12409, function (slot0)
		if slot0.ret == 0 then
			getProxy(LoveLetterProxy):LevelUp(slot3_1)
			existCall(slot2_1.callback)
			pg.m02:sendNotification(GAME.LOVE_LETTER_LEVEL_UP_DONE, {
				groupId = slot3_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.ret] .. slot0.ret)
		end
	end)
end

return slot0

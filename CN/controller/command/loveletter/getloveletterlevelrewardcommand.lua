slot0 = class("GetLoveLetterLevelRewardCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot4, slot3_1
	slot3_1 = slot1:getBody().list

	if not getProxy(LoveLetterProxy):CanGetReward(slot3_1) then
		return
	end

	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(12402, {
		id_list = slot3_1
	}, 12403, function (slot0)
		local slot1
		if slot0.result == 0 then
			getProxy(LoveLetterProxy):MarkReward(slot3_1)

			slot1 = PlayerConst.addTranDrop(slot0.drop_list)

			pg.m02:sendNotification(GAME.GET_LOVE_LETTER_REWARD_DONE, {
				list = slot3_1,
				awards = slot1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0

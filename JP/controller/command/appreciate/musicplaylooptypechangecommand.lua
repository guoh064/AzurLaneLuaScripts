slot0 = class("MusicPlayLoopTypeChangeCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot6, slot4_1, slot5_1
	slot3 = slot1:getBody().loopType
	slot4_1 = getProxy(AppreciateProxy)
	slot5_1 = nil

	if slot3 == "list" then
		slot5_1 = 0
	elseif slot3 == "random" then
		slot5_1 = 1
	elseif slot3 == "one" then
		slot5_1 = 2
	else
		return
	end

	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(17513, {
		music_no = slot4_1.mainMarkMusicId,
		music_mode = slot5_1
	}, 17514, function (slot0)
		if slot0.result == 0 then
			slot4_1:setMusicPlayerLoopType(slot5_1)
			slot0_1:sendNotification(GAME.APPRECIATE_CHANGE_MUSIC_PLAY_LOOP_TYPE_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

return slot0

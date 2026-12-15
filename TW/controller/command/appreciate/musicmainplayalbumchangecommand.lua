slot0 = class("MusicMainPlayAlbumChangeCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot6, slot4_1, slot5_1
	slot3 = slot1:getBody().albumName
	slot4_1 = getProxy(AppreciateProxy)
	slot5_1 = nil
	slot5_1 = slot3 == "none" and 0 or slot3 == "favor" and 999 or slot4_1:getAlbumMusicList(slot3)[1]

	if not slot5_1 then
		return
	end

	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(17513, {
		music_no = slot5_1,
		music_mode = slot4_1.musicPlayerLoopType
	}, 17514, function (slot0)
		if slot0.result == 0 then
			slot4_1:setMainPlayMusicAlbum(slot5_1)
			slot0_1:sendNotification(GAME.APPRECIATE_CHANGE_MAIN_PLAY_ALBUM_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

return slot0

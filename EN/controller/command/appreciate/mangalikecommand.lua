slot0 = class("MangaLikeCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot7, slot3_1, slot4_1, slot5_1, slot6_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.mangaID
	slot4_1 = slot2.action
	slot5_1 = slot2.mangaCB
	slot6_1 = getProxy(AppreciateProxy)

	print("17511 Send Manga ID", slot3_1)

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(17511, {
		id = slot3_1,
		action = slot4_1
	}, 17512, function (slot0)
		if slot0.result == 0 then
			if slot4_1 == MangaConst.SET_MANGA_LIKE then
				slot6_1:addMangaIDToLikeList(slot3_1)
			else
				slot6_1:removeMangaIDFromLikeList(slot3_1)
			end

			if slot5_1 then
				slot5_1()
			end

			slot0_1:sendNotification(GAME.APPRECIATE_MANGA_LIKE_DONE, {
				mangaID = slot3_1,
				action = slot4_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips("17512 Manga Like Fail:" .. tostring(slot0.result))
		end
	end)
end

return slot0

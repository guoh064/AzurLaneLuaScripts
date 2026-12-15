slot0 = class("MangaReadCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot3_1, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.mangaID
	slot4_1 = slot2.mangaCB
	slot5_1 = getProxy(AppreciateProxy)

	print("17509 Send Manga ID", slot3_1)

	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(17509, {
		id = slot3_1
	}, 17510, function (slot0)
		if slot0.result == 0 then
			slot5_1:addMangaIDToReadList(slot3_1)

			if slot4_1 then
				slot4_1()
			end

			slot0_1:sendNotification(GAME.APPRECIATE_MANGA_READ_DONE, {
				mangaID = slot3_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips("17510 Manga Read Fail" .. tostring(slot0.result))
		end
	end)
end

return slot0

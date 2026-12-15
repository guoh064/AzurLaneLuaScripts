slot0 = class("GalleryLikeCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot7, slot3_1, slot4_1, slot5_1, slot6_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.picID
	slot4_1 = slot2.isAdd
	slot5_1 = slot2.likeCBFunc
	slot6_1 = getProxy(AppreciateProxy)
	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(17505, {
		id = slot3_1,
		action = slot4_1
	}, 17506, function (slot0)
		if slot0.result == 0 then
			if slot4_1 == 0 then
				slot6_1:addPicIDToLikeList(slot3_1)
			elseif slot4_1 == 1 then
				slot6_1:removePicIDFromLikeList(slot3_1)
			end

			if slot5_1 then
				slot5_1()
			end

			slot0_1:sendNotification(GAME.APPRECIATE_GALLERY_LIKE_DONE, {
				picID = slot3_1,
				action = slot4_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips("Like Fail" .. tostring(slot0.result))
		end
	end)
end

return slot0

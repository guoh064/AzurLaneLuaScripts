slot0 = class("MusicLikeCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot6, slot3_1, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.musicID
	slot4_1 = slot2.isAdd
	slot5_1 = getProxy(AppreciateProxy)
	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(17507, {
		id = slot3_1,
		action = slot4_1
	}, 17508, function (slot0)
		if slot0.result == 0 then
			if slot4_1 == 0 then
				slot5_1:addMusicIDToLikeList(slot3_1)
			elseif slot4_1 == 1 then
				slot5_1:removeMusicIDFromLikeList(slot3_1)
			end
		else
			pg.TipsMgr.GetInstance():ShowTips("Like Fail" .. tostring(slot0.result))
		end
	end)
end

return slot0

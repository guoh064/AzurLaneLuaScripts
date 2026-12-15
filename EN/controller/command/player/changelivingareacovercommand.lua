slot0 = class("ChangeLivingAreaCoverCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot3_1, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.coverId
	slot4_1 = slot2.callback
	slot5_1 = getProxy(LivingAreaCoverProxy)
	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(11030, {
		livingarea_cover_id = slot3_1
	}, 11031, function (slot0)
		if slot0.result == 0 then
			slot5_1:UpdateCoverId(slot3_1)
			slot0_1:sendNotification(GAME.CHANGE_LIVINGAREA_COVER_DONE)
			pg.m02:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataCover(slot3_1, 2))

			if slot4_1 then
				slot4_1()
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0

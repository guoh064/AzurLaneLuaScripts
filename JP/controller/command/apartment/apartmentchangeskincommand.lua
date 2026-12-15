slot0 = class("ApartmentChangeSkinCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot7, slot3_1, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.groupId
	slot4_1 = slot2.skinId
	slot5_1 = getProxy(ApartmentProxy)

	if slot5_1:getApartment(slot3_1).skinId == slot4_1 then
		return
	end

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(28013, {
		ship_group = slot3_1,
		skin = slot4_1
	}, 28014, function (slot0)
		if slot0.result == 0 then
			slot5_1:ModifyApartment(slot3_1, {
				skinId = slot4_1
			})
			slot0_1:sendNotification(GAME.APARTMENT_CHANGE_SKIN_DONE, slot5_1:getApartment(slot3_1))
			pg.m02:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataChangeSkin(slot4_1))
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0

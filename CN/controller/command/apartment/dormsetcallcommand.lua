slot0 = class("DormSetCallCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot6, slot2_1, slot4_1
	slot2_1 = slot1:getBody()
	slot3 = slot2_1 and slot2_1.callback
	slot4_1 = getProxy(ApartmentProxy)

	if slot4_1:getApartment(slot2_1.groupId):GetSetCallCd() > 0 then
		return
	end

	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(28021, {
		ship_group = slot2_1.groupId,
		name = slot2_1.callName
	}, 28022, function (slot0)
		if slot0.result == 0 then
			slot4_1:ModifyApartment(slot2_1.groupId, {
				callName = slot2_1.callName,
				setCallCd = pg.TimeMgr.GetInstance():GetServerTime() + 172800
			})
			slot0_1:sendNotification(GAME.DORM_SET_CALL_DONE, {
				apartment = slot4_1:getApartment(slot2_1.groupId)
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("dorm3d set call name error: ", slot0.result))
		end
	end)
end

return slot0

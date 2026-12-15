slot0 = class("EducateSetCallCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot2_1
	slot2_1 = slot1:getBody()
	slot3 = slot2_1 and slot2_1.callback

	pg.ConnectionMgr.GetInstance():Send(27031, {
		name = slot2_1.name
	}, 27032, function (slot0)
		if slot0.result == 0 then
			getProxy(EducateProxy):GetCharData():SetCallName(slot2_1.name)
			slot0_1:sendNotification(GAME.EDUCATE_SET_CALL_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("educate set call name error: ", slot0.result))
		end
	end)
end

return slot0

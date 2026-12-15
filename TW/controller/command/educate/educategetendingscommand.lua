slot0 = class("EducateGetEndingsCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3_1
	slot3_1 = slot1
	slot2 = slot1.getBody(slot3_1)
	slot3_1 = slot2 and slot2.callback

	pg.ConnectionMgr.GetInstance():Send(27010, {
		type = 0
	}, 27011, function (slot0)
		if slot0.endings then
			getProxy(EducateProxy):SetEndings(slot0.endings, slot0.qualifieds)
			slot0_1:sendNotification(GAME.EDUCATE_GET_ENDINGS_DONE)

			if slot3_1 then
				slot3_1()
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("educate get endings error: ", slot0.result))
		end
	end)
end

return slot0

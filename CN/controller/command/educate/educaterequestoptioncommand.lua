slot0 = class("EducateRequestOptionCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3_1
	slot3_1 = slot1
	slot2 = slot1.getBody(slot3_1)
	slot3_1 = slot2 and slot2.callback

	pg.ConnectionMgr.GetInstance():Send(27045, {
		type = 1
	}, 27046, function (slot0)
		if slot0.result == 0 then
			getProxy(EducateProxy):initRandomOpts(slot0.opts)
			slot0_1:sendNotification(GAME.EDUCATE_REQUEST_OPTION_DONE)

			if slot3_1 then
				slot3_1()
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("educate request option data error: ", slot0.result))
		end
	end)
end

return slot0

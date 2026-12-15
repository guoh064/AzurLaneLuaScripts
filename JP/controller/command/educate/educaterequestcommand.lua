slot0 = class("EducateRequestCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot3_1
	slot3_1 = slot1
	slot2 = slot1.getBody(slot3_1)
	slot3_1 = slot2 and slot2.callback

	pg.ConnectionMgr.GetInstance():Send(27000, {
		type = 1
	}, 27001, function (slot0)
		if slot0.result == 0 then
			getProxy(EducateProxy):initData(slot0)

			if slot3_1 then
				slot3_1()
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("educate request error: ", slot0.result))
		end
	end)
end

return slot0

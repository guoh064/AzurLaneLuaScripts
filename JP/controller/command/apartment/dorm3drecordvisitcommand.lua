slot0 = class("Dorm3dRecordVisitCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot3, slot2_1
	slot2_1 = slot1:getBody()
	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(28036, {
		ship_id = slot2_1
	}, 28037, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = getProxy(ApartmentProxy)

			slot1:ModifyApartment(slot2_1, {
				visitTime = pg.TimeMgr.GetInstance():GetServerTime()
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0

slot0 = class("NewEducateRequestCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot3_1
	slot3_1 = slot1
	slot2 = slot1.getBody(slot3_1)
	slot3_1 = slot2 and slot2.callback

	pg.ConnectionMgr.GetInstance():Send(29001, {
		id = slot2.id
	}, 29002, function (slot0)
		if slot0.result == 0 then
			getProxy(NewEducateProxy):UpdateChar(slot0.tb, slot0.permanent)
			existCall(slot3_1)
		else
			pg.TipsMgr.GetInstance():ShowTips("NewEducate_Request: " .. slot0.result)
		end
	end)
end

return slot0

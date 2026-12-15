slot0 = class("NewEducateResetCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot3_1, slot4_1
	slot3_1 = slot1
	slot2 = slot1.getBody(slot3_1)
	slot3_1 = slot2 and slot2.callback
	slot4_1 = slot2.id

	pg.ConnectionMgr.GetInstance():Send(29007, {
		id = slot4_1,
		difficulty = slot2.difficulty
	}, 29008, function (slot0)
		if slot0.result == 0 then
			getProxy(NewEducateProxy):ResetChar(slot4_1, slot0.tb)
			getProxy(NewEducateProxy):GetCurChar():GetFSM():SetSystemNo(NewEducateFSM.SYSTEM.INIT)
			existCall(slot3_1)
		else
			pg.TipsMgr.GetInstance():ShowTips("NewEducate_Reset: " .. slot0.result)
		end
	end)
end

return slot0

slot0 = class("NewEducateSetCallCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot4_1
	slot2 = slot1:getBody()
	slot4_1 = slot2.name
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(29009, {
		id = slot2.id,
		name = slot4_1
	}, 29010, function (slot0)
		if slot0.result == 0 then
			getProxy(NewEducateProxy):GetCurChar():SetCallName(slot4_1)
			slot0_1:sendNotification(GAME.NEW_EDUCATE_SET_CALL_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips("NewEducate_SetCall: " .. slot0.result)
		end
	end)
end

return slot0

slot0 = class("SendMsgCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot3
	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(50102, {
		type = 1,
		content = slot1:getBody()
	})
end

return slot0

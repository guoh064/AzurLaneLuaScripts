slot0 = class("GuildSendMsgCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot3
	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(60007, {
		chat = slot1:getBody()
	})
end

return slot0

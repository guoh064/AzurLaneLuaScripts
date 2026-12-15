slot0 = class("GetGuildChatListCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot6, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot3 = GuildConst.CHAT_LOG_MAX_COUNT
	slot4_1 = getProxy(GuildProxy)
	slot5_1 = slot4_1:getData()

	if not slot5_1 then
		return
	end

	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(60100, {
		count = slot3
	}, 60101, function (slot0)
		local slot1, slot2, slot3
		slot4_1.isGetChatMsg = true
		slot1 = {}
		slot2 = ipairs
		slot3 = slot0.chat_list or {}

		for slot5, slot6 in slot2(slot3) do
			slot4_1:addMsg(slot5_1:warpChatInfo(slot6))
		end

		slot0_1:sendNotification(GAME.GET_GUILD_CHAT_LIST_DONE)
	end)
end

return slot0

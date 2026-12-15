slot0 = class("EmojiInfoRequestCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3
	slot2 = slot1:getBody()
	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(11601, {
		type = 0
	}, 11602, function (slot0)
		local slot1
		if slot0.emoji_list then
			print("request emoji info success")

			slot1 = getProxy(EmojiProxy)

			for slot5, slot6 in ipairs(slot0.emoji_list) do
				if pg.emoji_template[slot6].achieve == 1 then
					slot1:addToEmojiIDLIst(slot6)
				end
			end

			slot1:loadNewEmojiIDList()
			slot1:setInitedTag()
			slot0_1:sendNotification(GAME.REQUEST_EMOJI_INFO_FROM_SERVER_DONE)
		end
	end)
end

return slot0

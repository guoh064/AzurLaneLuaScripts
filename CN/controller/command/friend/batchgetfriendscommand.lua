slot0 = class("BatchGetFriendsCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot6, slot11, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.callback
	slot4_1 = {}
	slot5 = {}

	for slot9, slot10 in ipairs(slot2.list) do
		slot11 = getProxy(IslandProxy):GetPlayerDataCache(slot10)

		if not slot11 then
			table.insert(slot5, slot10)
		else
			table.insert(slot4_1, slot11)
		end
	end

	if #slot5 == 0 then
		slot3_1(slot4_1)
		slot0_1:sendNotification(GAME.BATCH_GET_FRIEND_DONE)

		return
	end

	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(50018, {
		user_id_list = slot5
	}, 50019, function (slot0)
		local slot6
		for slot4, slot5 in ipairs(slot0.user_list) do
			slot6 = Friend.New(slot5)

			table.insert(slot4_1, slot6)
			getProxy(IslandProxy):AddPlayerDataCache(slot6)
		end

		slot3_1(slot4_1)
		slot0_1:sendNotification(GAME.BATCH_GET_FRIEND_DONE)
	end)
end

return slot0

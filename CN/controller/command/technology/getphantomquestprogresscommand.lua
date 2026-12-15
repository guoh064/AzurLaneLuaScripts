slot0 = class("GetPhantomQuestProgressCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot4_1
	slot2 = slot1:getBody()
	slot4_1 = slot2.callback
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(12212, {
		ship_id_list = slot2.shipIds
	}, 12213, function (slot0)
		local slot1_2
		slot1_2 = {}

		underscore.each(slot0.ship_count_list, function (slot0)
			slot1_2[slot0.key] = slot0.value
		end)
		getProxy(TechnologyProxy):updatePhantomQuestProgress(3, slot1_2)
		existCall(slot4_1)
		slot0_1:sendNotification(GAME.GET_PHANTOM_QUEST_PROGRESS_DONE)
	end)
end

return slot0

slot0 = class("ReqPlayerAssistCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot6, slot3_1, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.playerIds
	slot4_1 = slot2.callback
	slot5_1 = slot2.type
	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(12301, {
		type = slot5_1,
		id_list = slot3_1
	}, 12302, function (slot0)
		local slot1, slot2, slot8
		slot1 = getProxy(PlayerProxy)
		slot2 = nil

		if slot5_1 == Player.ASSISTS_TYPE_SHAM then
			slot2 = slot1.playerAssists
		elseif slot5_1 == Player.ASSISTS_TYPE_GUILD then
			slot2 = slot1.playerGuildAssists
		end

		for slot6, slot7 in ipairs(slot0.ship_list) do
			slot8 = {
				playerId = slot3_1[slot6],
				timeStamp = pg.TimeMgr.GetInstance():GetServerTime()
			}

			if slot7 and pg.ship_data_statistics[slot7.template_id] then
				slot8.ship = Ship.New(slot7)
			end

			slot2[slot8.playerId] = slot8
		end

		if slot4_1 then
			slot4_1()
		end
	end)
end

return slot0

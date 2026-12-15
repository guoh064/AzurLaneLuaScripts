slot0 = class("GuildGetAssaultFleetCommand", import(".GuildEventBaseCommand"))

slot0.execute = function(slot0_1, slot1)
	local slot5, slot3_1, slot4_1
	slot3_1 = slot1:getBody().callback
	slot4_1 = getProxy(GuildProxy)

	if not slot4_1:ShouldRequestForamtion() then
		if slot3_1 then
			slot3_1()
		end

		return
	end

	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(61011, {
		type = 0
	}, 61012, function (slot0)
		local slot1, slot2, slot3, slot4, slot9, slot10, slot11
		if slot0.result == 0 then
			slot1 = slot4_1:getData()
			slot2 = {}
			slot3 = ipairs
			slot4 = slot0.recommends or {}

			for slot6, slot7 in slot3(slot4) do
				if not slot2[slot7.user_id] then
					slot2[slot7.user_id] = {}
				end

				table.insert(slot2[slot7.user_id], slot7.ship_id)
			end

			for slot6, slot7 in ipairs(slot0.ships) do
				slot9 = slot1:getMemberById(slot7.user_id)

				if slot9 then
					slot10 = GuildAssaultFleet.New(slot7)
					slot11 = slot2[slot9.id]

					if slot11 then
						slot10:SetRecommendList(slot11)
					end

					slot9:UpdateAssaultFleet(slot10)
				end
			end

			slot4_1:updateGuild(slot1)
			slot0_1:sendNotification(GAME.GUILD_GET_ASSAULT_FLEET_DONE)
			pg.ShipFlagMgr.GetInstance():UpdateFlagShips("inGuildEvent")

			if slot3_1 then
				slot3_1()
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0

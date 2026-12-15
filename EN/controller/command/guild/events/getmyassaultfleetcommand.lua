slot0 = class("GetMyAssaultFleetCommand", import(".GuildEventBaseCommand"))

slot0.execute = function(slot0_1, slot1)
	local slot4, slot3_1
	slot3_1 = slot1:getBody().callback
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(61009, {
		type = 0
	}, 61010, function (slot0)
		local slot1, slot2, slot3, slot4, slot5, slot11
		if slot0.result == 0 then
			local slot6_2, slot7_2
			slot1 = getProxy(GuildProxy)
			slot2 = slot1:getData()
			slot3 = getProxy(PlayerProxy):getRawData().id
			slot4 = slot2:getMemberById(slot3)

			assert(slot4)

			slot5 = GuildAssaultFleet.New({})
			slot6_2 = {}
			slot7_2 = {}

			_.each(slot0.person_ships, function (slot0)
				slot6_2[slot0.pos] = Ship.New(slot0.ship)
				slot7_2[slot0.pos] = slot0.last_time
			end)

			slot11 = slot6_2

			slot5:InitShips(slot3, slot11)
			slot4:UpdateExternalAssaultFleet(slot5)
			slot1:updateGuild(slot2)

			slot1.isFetchAssaultFleet = true

			for slot11, slot12 in ipairs(slot7_2) do
				slot1:UpdatePosCdTime(slot11, slot12)
			end

			slot0_1:sendNotification(GAME.GUILD_GET_MY_ASSAULT_FLEET_DONE)

			if slot3_1 then
				slot3_1()
			end

			return
		end

		pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
	end)
end

return slot0

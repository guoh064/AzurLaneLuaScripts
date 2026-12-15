local slot0_0
slot0_0 = class("GuildRefreshRecommandShipCommand", pm.SimpleCommand)

slot0_0.execute = function(slot0_1, slot1)
	local slot4, slot3_1
	slot3_1 = slot1:getBody().callback

	if slot0_0.TIME and pg.TimeMgr.GetInstance():GetServerTime() < slot0_0.TIME then
		if slot3_1 then
			slot3_1()
		end

		return
	end

	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(61035, {
		type = 0
	}, 61036, function (slot0)
		local slot1, slot2, slot3, slot10, slot11
		slot1 = {}
		slot2 = ipairs
		slot3 = slot0.recommends or {}

		for slot5, slot6 in slot2(slot3) do
			if not slot1[slot6.user_id] then
				slot1[slot6.user_id] = {}
			end

			table.insert(slot1[slot6.user_id], slot6.ship_id)
		end

		slot2 = getProxy(GuildProxy)
		slot3 = slot2:getData()

		for slot8, slot9 in ipairs(slot3:GetMembers()) do
			slot10 = slot1[slot9.id]
			slot11 = slot9:GetAssaultFleet()

			slot11:ClearAllRecommandShip()

			if slot10 then
				slot11:SetRecommendList(slot10)
			end
		end

		slot2:updateGuild(slot3)
		slot0_1:sendNotification(GAME.REFRESH_ALL_ASSULT_SHIP_RECOMMAND_STATE_DONE)

		slot0_0.TIME = pg.TimeMgr.GetInstance():GetServerTime() + 3

		if slot3_1 then
			slot3_1()
		end
	end)
end

return slot0_0

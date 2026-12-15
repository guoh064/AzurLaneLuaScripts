slot0 = class("IslandGetFriendTradeRankCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot5, slot6, slot9, slot10, slot3_1, slot4_1, slot8_1, slot11_1
	slot3_1 = slot1:getBody().callback
	slot4_1 = getProxy(IslandProxy):GetIsland():GetTradeAgency()

	if not slot4_1:ShouldRefreshRank() then
		if slot3_1 then
			slot3_1()
		end

		return
	end

	slot5 = GetZeroTime()
	slot6 = GetZeroTime()

	if pg.TimeMgr.GetInstance():GetServerHour() <= 2 then
		slot6 = slot6 - 86400
	end

	slot8_1 = slot6 + 10800
	slot9 = slot0_1:CollectFirends()

	if #slot9 <= 0 then
		if slot3_1 then
			slot3_1()
		end

		return
	end

	slot10 = {}
	slot11_1 = {}

	for slot15, slot16_1 in pairs(slot9) do
		table.insert(slot10, function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:Send(slot16_1, function (slot0)
				table.insert(slot11_1, slot0)
				slot0_2()
			end)
		end)
	end

	seriesAsync(slot10, function ()
		slot4_1:SetRanks(slot11_1, slot8_1)

		if slot3_1 then
			slot3_1()
		end
	end)
end

slot0.CollectFirends = function(slot0)
	slot1 = getProxy(FriendProxy)

	return _.map(slot1:getAllFriends(), function (slot0)
		return slot0.id
	end)
end

slot0.Send = function(slot0, slot1_1, slot2_1)
	local slot4, slot3_1
	slot3_1 = pg.TimeMgr.GetInstance()
	slot3_1 = slot3_1:GetServerTime()
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(21243, {
		island_id = slot1_1
	}, 21244, function (slot0)
		local slot3, slot5
		slot3 = getProxy(FriendProxy):getFriend(slot1_1)
		slot5 = {
			id = slot1_1,
			value = slot0.today_price.timestamp <= slot3_1 and 0 or slot0.today_price.price,
			skinId = slot3 and slot3.skinId or 100000,
			islandLevel = slot0.island_lv,
			name = slot3 and slot3.name or ""
		}

		slot2_1(IslandTradeRank.New(slot5))
	end)
end

return slot0

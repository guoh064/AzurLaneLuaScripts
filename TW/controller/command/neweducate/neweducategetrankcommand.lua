local slot0, slot1_0, slot2_0
slot0 = class("NewEducateGetRankCommand", pm.SimpleCommand)
slot1_0 = 100
slot2_0 = 5

slot0.execute = function(slot0_1, slot1)
	local slot2, slot10, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.type
	slot4_1 = slot2.tbId
	slot5_1 = getProxy(PlayerProxy)
	slot5_1 = slot5_1:getData().id
	slot6_1 = nil
	slot7_1 = {}

	slot8_1 = function(slot0, slot1_2)
		local slot2
		if #slot7_1 < (slot0 - 1) * slot1_0 / slot2_0 then
			slot1_2()

			return
		end

		slot2 = pg.ConnectionMgr.GetInstance()

		slot2:Send(18201, {
			page = slot0,
			type = slot3_1,
			act_id = slot4_1
		}, 18202, function (slot0)
			local slot6
			for slot4, slot5 in ipairs(slot0.list) do
				slot6 = PowerRank.New(slot5, slot3_1)

				slot6:setArenaRank(slot5.arena_rank)
				table.insert(slot7_1, slot6)

				if slot6.id == slot5_1 then
					slot6_1 = slot6
				end
			end

			slot1_2()
		end)
	end

	slot9_1 = function(slot0_2)
		local slot1
		slot1 = pg.ConnectionMgr.GetInstance()

		slot1:Send(18203, {
			type = slot3_1,
			act_id = slot4_1
		}, 18204, function (slot0)
			local slot1, slot2, slot3, slot4
			slot1 = getProxy(PlayerProxy):getData()
			slot2 = getProxy(NewEducateProxy):GetCurChar():GetCallName()
			slot3 = getProxy(BayProxy):getShipById(slot1.character)
			slot4 = {
				user_id = slot1.id,
				point = slot0.point,
				name = slot1.name .. "|" .. slot2,
				lv = slot1.level,
				arena_rank = slot1.maxRank,
				icon = slot3:getConfig("id"),
				skin_id = slot3.skinId,
				propose = slot3.propose and 1 or 0,
				remoulded = slot3:isRemoulded() and 1 or 0
			}
			slot6_1 = PowerRank.New(slot4, slot3_1)

			slot6_1:setRank(slot0.rank)
			slot0_2()
		end)
	end

	slot10 = {}

	for slot14_1 = 1, slot2_0 do
		table.insert(slot10, function (slot0)
			slot8_1(slot14_1, slot0)
		end)
	end

	table.insert(slot10, function (slot0)
		if not slot6_1 then
			slot9_1(slot0)
		else
			slot0()
		end
	end)
	seriesAsync(slot10, function ()
		local slot0
		if #slot7_1 > 0 then
			slot0_1:HandleSamePoint(slot4_1, slot7_1)
		end

		slot0 = getProxy(BillboardProxy)

		slot0:setRankList(slot3_1, slot4_1, slot7_1)
		slot0:setPlayerRankData(slot3_1, slot4_1, slot6_1)
		slot0_1:sendNotification(GAME.NEW_EDUCATE_GET_RANK_DONE, {
			type = slot3_1,
			tbId = slot4_1,
			list = slot7_1,
			playerInfo = slot6_1
		})
	end)
end

slot0.HandleSamePoint = function(slot0, slot1, slot2)
	local slot5, slot11, slot3_1, slot4_1
	slot3_1 = {}
	slot4_1 = {}

	slot5 = function(slot0)
		local slot2
		slot2 = 0

		for slot6 = 1, table.indexof(slot3_1, slot0) - 1 do
			slot2 = slot2 + slot4_1[slot3_1[slot6]]
		end

		return slot2 + 1
	end

	for slot9, slot10 in ipairs(slot2) do
		slot11 = slot10.power

		if not table.contains(slot3_1, slot11) then
			table.insert(slot3_1, slot11)

			slot4_1[slot11] = 1
		else
			slot4_1[slot11] = slot4_1[slot11] + 1
		end
	end

	table.sort(slot3_1, function (slot0, slot1)
		return slot1 < slot0
	end)

	for slot9, slot10 in ipairs(slot2) do
		slot10:setRank(slot5(slot10.power))
	end
end

return slot0

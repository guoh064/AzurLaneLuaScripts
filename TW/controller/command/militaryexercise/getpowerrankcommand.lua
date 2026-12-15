local slot0, slot1_0, slot2_0
slot0 = class("GetPowerRankCommand", pm.SimpleCommand)
slot1_0 = 100
slot2_0 = 5

slot0.execute = function(slot0_1, slot1)
	local slot2, slot11, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.type
	slot4_1 = slot2.activityId

	assert(slot3_1, "type can not be nil")

	slot5_1 = getProxy(BillboardProxy)

	slot6_1 = function(slot0, slot1)
		slot5_1:setRankList(slot3_1, slot4_1, slot0)
		slot5_1:setPlayerRankData(slot3_1, slot4_1, slot1)
		slot0_1:sendNotification(GAME.GET_POWERRANK_DONE, {
			list = slot0,
			type = slot3_1,
			playerRankinfo = slot1,
			activityId = slot4_1
		})
	end

	if slot3_1 == PowerRank.TYPE_MILITARY_RANK then
		slot7_1 = pg.ConnectionMgr.GetInstance()

		slot7_1:Send(18006, {
			type = 0
		}, 18007, function (slot0)
			local slot1, slot2, slot3, slot4, slot5, slot7
			slot1 = {}

			for slot5, slot6 in ipairs(slot0.arena_rank_lsit) do
				slot7 = PowerRank.New(slot6, slot3_1)

				slot7:setRank(slot5)
				slot7:setArenaRank(SeasonInfo.getEmblem(slot6.score, slot5))
				table.insert(slot1, slot7)
			end

			slot2 = getProxy(PlayerProxy):getData()
			slot3 = getProxy(BayProxy):GetShipPhantom(slot2:GetFlagShipPhantomMark())
			slot4 = {
				id = slot2.id,
				level = slot2.level,
				name = slot2.name,
				score = slot2.score,
				arena_rank = SeasonInfo.getEmblem(slot2.score, slot2.rank),
				icon = slot3:getConfig("id"),
				skin_id = slot3:getSkinId(),
				propose = slot3.propose and 1 or 0,
				remoulded = slot3:isRemoulded() and 1 or 0
			}
			slot5 = PowerRank.New(slot4, slot3_1)

			slot5:setRank(slot2.rank)
			slot6_1(slot1, slot5)
		end)
	else
		local slot8_1, slot9_1, slot10_1
		slot7_1 = {}

		slot8_1 = function(slot0, slot1_2)
			local slot2, slot6
			if #slot7_1 < (slot0 - 1) * slot1_0 / slot2_0 then
				slot1_2()

				return
			end

			slot2 = pg.ConnectionMgr.GetInstance()
			slot6 = slot4_1

			slot2:Send(18201, {
				page = slot0,
				type = slot3_1,
				act_id = slot6 or 0
			}, 18202, function (slot0)
				for slot4, slot5 in ipairs(slot0.list) do
					table.insert(slot7_1, PowerRank.New(slot5, slot3_1))
				end

				slot1_2()
			end)
		end

		slot9_1 = nil

		slot10_1 = function(slot0_2)
			local slot1, slot5
			slot1 = pg.ConnectionMgr.GetInstance()
			slot5 = slot4_1

			slot1:Send(18203, {
				type = slot3_1,
				act_id = slot5 or 0
			}, 18204, function (slot0)
				local slot1, slot2, slot3, slot4
				slot1 = getProxy(PlayerProxy):getData()
				slot2 = getProxy(BayProxy):GetShipPhantom(slot1:GetFlagShipPhantomMark())
				slot3 = nil

				if slot3_1 == PowerRank.TYPE_POWER then
					slot3 = getProxy(BayProxy):getBayPower()
				elseif slot3_1 == PowerRank.TYPE_COLLECTION then
					slot3 = getProxy(CollectionProxy):getCollectionCount()
				elseif slot3_1 == PowerRank.TYPE_PT or slot3_1 == PowerRank.TYPE_ACT_BOSS_BATTLE then
					assert(slot4_1)

					slot4 = getProxy(ActivityProxy):getActivityById(slot4_1)
					slot3 = slot4 and slot4.data1 or slot0.point
				elseif slot3_1 == PowerRank.TYPE_CHALLENGE then
					slot4 = PowerRank:getActivityByRankType(PowerRank.TYPE_CHALLENGE)

					if getProxy(ChallengeProxy):getChallengeInfo() then
						slot3 = slot4 and (slot4 and getProxy(ChallengeProxy):getChallengeInfo():getGradeList().seasonMaxScore) or slot0.point
					else
						slot3 = slot0.point
					end
				elseif slot3_1 == PowerRank.TYPE_EXTRA_CHAPTER then
					slot4 = PowerRank:getActivityByRankType(PowerRank.TYPE_EXTRA_CHAPTER)
					slot3 = slot4 and slot4.data1 or slot0.point
				elseif slot3_1 == PowerRank.TYPE_BOSSRUSH then
					slot4 = PowerRank:getActivityByRankType(PowerRank.TYPE_BOSSRUSH)
					slot3 = slot4 and slot4.data1 or slot0.point
				else
					slot3 = slot0.point
				end

				slot4 = {
					user_id = slot1.id,
					point = slot3,
					name = slot1.name,
					lv = slot1.level,
					arena_rank = slot1.maxRank,
					icon = slot2:getConfig("id"),
					skin_id = slot2:getSkinId(),
					propose = slot2.propose and 1 or 0,
					remoulded = slot2:isRemoulded() and 1 or 0
				}
				slot9_1 = PowerRank.New(slot4, slot3_1)

				slot9_1:setRank(slot0.rank)
				slot0_2()
			end)
		end

		slot11 = {}

		for slot15_1 = 1, slot2_0 do
			table.insert(slot11, function (slot0)
				slot8_1(slot15_1, slot0)
			end)
		end

		table.insert(slot11, function (slot0)
			slot10_1(slot0)
		end)
		seriesAsync(slot11, function ()
			local slot2, slot8
			if #slot7_1 > 0 and slot9_1 then
				local slot0_2, slot1_2
				slot0_2 = {}
				slot1_2 = {}

				slot2 = function(slot0)
					local slot2
					slot2 = 0

					for slot6 = 1, table.indexof(slot0_2, slot0) - 1 do
						slot2 = slot2 + slot1_2[slot0_2[slot6]]
					end

					return slot2 + 1
				end

				for slot6, slot7 in ipairs(slot7_1) do
					slot8 = slot7.power

					if not table.contains(slot0_2, slot8) then
						table.insert(slot0_2, slot8)

						slot1_2[slot8] = 1
					else
						slot1_2[slot8] = slot1_2[slot8] + 1
					end
				end

				table.sort(slot0_2, function (slot0, slot1)
					return slot1 < slot0
				end)

				for slot6, slot7 in ipairs(slot7_1) do
					slot7:setRank(slot2(slot7.power))
				end
			end

			slot6_1(slot7_1, slot9_1)
		end)
	end
end

return slot0

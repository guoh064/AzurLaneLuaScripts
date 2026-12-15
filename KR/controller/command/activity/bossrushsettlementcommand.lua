local slot0_0
slot0_0 = class("BossRushSettlementCommand", pm.SimpleCommand)

slot0_0.execute = function(slot0_1, slot1)
	local slot3, slot2_1
	slot2_1 = slot1.body
	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(11202, {
		cmd = 2,
		activity_id = slot2_1.actId
	}, 11203, function (slot0)
		local slot1, slot3, slot6, slot8, slot9
		if slot0.result == 0 then
			local slot2_2, slot4_2, slot7_2
			slot1 = getProxy(ActivityProxy):getActivityById(slot2_1.actId)
			slot2_2 = slot1:GetSeriesData()
			slot3 = slot2_2:GetMode() == BossRushSeriesData.MODE.SINGLE

			slot1:SetSeriesData(nil)

			slot4_2 = PlayerConst.GetTranAwards(slot2_1, slot0)
			slot6 = getProxy(ActivityProxy):GetBossRushRuntime(slot2_1.actId).settlementData
			getProxy(ActivityProxy):GetBossRushRuntime(slot1.id).settlementData = nil
			slot7_2 = nil

			if slot6.win then
				slot8 = slot0.number[1]
				slot8 = slot8 or 0

				if slot8 ~= 0 then
					getProxy(ChapterAutoProxy):UpdateRecord(ChapterAutoProxy.TYPE.RUSH, slot6.seriesId, slot8)
				end

				slot1:AddPassSeries(slot6.seriesId, slot3)
				getProxy(ChapterProxy):addRemasterPassCount(slot6.seriesId, slot2_1.actId)

				slot9 = BossRushChapterRemasterHelper.GetActivityRemasterByFinalSeriesId(slot2_1.actId, slot6.seriesId)
				slot7_2 = slot9 and slot9.memory_group

				if slot1:getConfig("type") ~= ActivityConst.ACTIVITY_TYPE_BOSS_RUSH_DAL_COLLAB then
					slot1:AddUsedBonus(slot6.seriesId)
				end
			end

			for slot11, slot12 in ipairs(slot6) do
				table.insertto(slot4_2, slot12.drops)
				table.insertto(slot4_2, slot12.extraDrops)
			end

			if slot2_2 then
				slot2_2:AddFinalResults(slot6)
			end

			slot8 = getProxy(ActivityProxy)

			slot8:updateActivity(slot1)
			seriesAsync({
				function (slot0, slot1)
					local slot2
					slot2 = {
						seriesData = slot2_2,
						activityId = slot2_1.actId,
						awards = slot4_2,
						callback = slot0
					}

					if slot2_1.callback then
						slot2_1.callback(slot2)
					else
						slot0_1:sendNotification(GAME.BOSSRUSH_SETTLE_DONE, slot2)
					end
				end,
				function (slot0_3)
					if not BossRushChapterRemasterHelper.UnlockMemoryGroupStoriesAndShowMsgBox(slot7_2, function (slot0)
						slot0_3(slot0)
					end) then
						slot0_3({})
					end
				end
			})

			return
		end

		pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
	end)
end

slot0_0.ConcludeEXP = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot14, slot20, slot23, slot24, slot25
	slot3 = slot0.system
	slot4 = slot0.arg1
	slot5 = nil

	if slot3 == SYSTEM_BOSS_RUSH_COLLABRATE then
		for slot9, slot10 in ipairs(pg.extraenemy_series_template) do
			if table.contains(pg.extraenemy_series_template[slot10].activity_series_enemy_id, slot4) then
				slot5 = CollabrateBossRushSeriesData.New({
					id = slot10,
					actId = slot1.id
				})
				slot4 = slot10

				break
			end
		end
	else
		slot5 = BossRushSeriesData.New({
			id = slot4
		})
	end

	slot6 = {
		seriesId = slot4
	}
	slot7 = true
	slot8 = slot2 and slot2[#slot0.re40004]

	if slot8 then
		slot7 = ys.Battle.BattleConst.BattleScore.C < slot8.statistics._battleScore
	end

	slot6.win = slot7

	for slot12, slot13 in ipairs(slot0.re40004) do
		slot6[slot12] = {}
		slot14, slot6[slot12].newShips = slot0_0.addShipsExp(slot13.ship_exp_list, slot3 == SYSTEM_BOSS_RUSH or slot3 == SYSTEM_BOSS_RUSH_COLLABRATE)
		slot6[slot12].oldShips = slot14
		slot6[slot12].oldCmds, slot6[slot12].newCmds = slot0_0.GenerateCommanderExp(slot13.commander_exp)
		slot6[slot12].mvp = slot13.mvp
		slot6[slot12].drops, slot6[slot12].extraDrops = slot0_0.GeneralLoot(slot13)
		slot20 = 0

		if pg.battle_cost_template[slot3].oil_cost > 0 then
			local slot22_1
			slot22_1 = {
				{
					0,
					0
				},
				{
					0,
					0
				}
			}

			table.Foreach(slot14, function (slot0, slot1)
				local slot3, slot5
				slot3 = slot1:getEndBattleExpend()
				slot5 = slot1:getTeamType() == TeamType.Submarine and 2 or 1
				slot22_1[slot5][1] = slot22_1[slot5][1] + slot1:getStartBattleExpend()
				slot22_1[slot5][2] = slot22_1[slot5][2] + slot3
			end)

			slot23 = slot5:GetOilLimit()
			slot24 = slot22_1[1][2]

			if slot23[1] > 0 then
				slot24 = math.clamp(slot23[1] - slot22_1[1][1], 0, slot22_1[1][2])
			end

			slot25 = slot22_1[2][2]

			if slot23[1] > 0 then
				slot25 = math.clamp(slot23[2] - slot22_1[2][1], 0, slot22_1[2][2])
			end

			slot20 = slot24 + slot25
		end

		slot6[slot12].playerExp = slot0_0.GeneralPlayerCosume(slot3, slot7, slot20, slot13.player_exp)
	end

	return slot6
end

slot0_0.addShipsExp = function(slot0, slot1)
	local slot2, slot3, slot4, slot10, slot11, slot12, slot13, slot14, slot15
	slot2 = {}
	slot3 = {}
	slot4 = getProxy(BayProxy)

	for slot8, slot9 in ipairs(slot0) do
		slot10 = slot9.ship_id
		slot11 = slot9.exp
		slot12 = slot9.intimacy
		slot13 = slot9.energy
		slot14 = slot4:getShipById(slot10)
		slot2[slot10] = Clone(slot14)
		slot2[slot10].expAdd = slot11

		slot14:addExp(slot11, slot1)

		if slot1 then
			slot15 = pg.gameset.level_get_proficency.key_value

			if (slot15 < slot14.level or slot14.level == slot15 and slot14.exp > 0) and pg.ship_data_template[slot14.configId].can_get_proficency == 1 then
				getProxy(NavalAcademyProxy):AddCourseProficiency(slot11)
			end
		end

		if slot12 then
			slot14:addLikability(slot12 - 10000)
		end

		if slot13 then
			slot14:cosumeEnergy(slot13)
		end

		slot3[slot10] = Clone(slot14)

		slot4:updateShip(slot14)
	end

	return slot2, slot3
end

slot0_0.GenerateCommanderExp = function(slot0)
	local slot1, slot2
	slot1 = {}
	slot2 = {}
	slot3 = getProxy(CommanderProxy)

	for slot7, slot8 in ipairs(slot0) do
		slot9 = slot8.commander_id
		slot11 = slot3:getCommanderById(slot9)
		slot1[slot9] = Clone(slot11)
		slot1[slot9].expAdd = slot8.exp

		slot11:addExp(slot8.exp)

		slot2[slot9] = Clone(slot11)

		slot3:updateCommander(slot11)
	end

	return slot1, slot2
end

slot0_0.GeneralLoot = function(slot0)
	local slot1
	slot1 = {
		drops = slot0.drop_info,
		extraDrops = slot0.extra_drop_info
	}

	for slot5, slot6 in pairs(slot1) do
		slot1[slot5] = PlayerConst.addTranDrop(slot6)

		underscore.each(slot1[slot5], function (slot0)
			local slot2
			if slot0.type == DROP_TYPE_SHIP then
				slot2 = getProxy(CollectionProxy)
				slot0.virgin = slot2 and slot2.shipGroups[pg.ship_data_template[slot0.id].group_type] == nil
			end
		end)
	end

	return slot1.drops, slot1.extraDrops
end

slot0_0.GeneralPlayerCosume = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot7
	slot4 = getProxy(PlayerProxy)
	slot5 = slot4:getData()
	slot6 = {
		oldPlayer = {
			level = slot5.level,
			exp = slot5.exp
		},
		addExp = slot3
	}

	slot5:addExp(slot3)

	slot7 = pg.battle_cost_template[slot0]

	if slot7.oil_cost > 0 and slot1 then
		slot5:consume({
			gold = 0,
			oil = slot2
		})
	end

	if slot7.attack_count > 0 then
		if slot7.attack_count == 1 then
			slot5:increaseAttackCount()

			if slot1 then
				slot5:increaseAttackWinCount()
			end
		elseif slot7.attack_count == 2 then
			slot5:increasePvpCount()

			if slot1 then
				slot5:increasePvpWinCount()
			end
		end
	end

	slot4:updatePlayer(slot5)

	slot6.newPlayer = Clone(slot5)

	return slot6
end

return slot0_0

slot0 = class("BattleGateScenario")
ys.Battle.BattleGateScenario = slot0
slot0.__name = "BattleGateScenario"

slot0.Entrance = function(slot0, slot1_1)
	local slot7, slot9, slot10, slot12, slot13, slot15, slot16, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1, slot8_1, slot17_1, slot18_1, slot20_1, slot21_1, slot22_1
	if BeginStageCommand.DockOverload() then
		getProxy(ChapterProxy):StopAutoFight(ChapterConst.AUTOFIGHT_STOP_REASON.DOCK_OVERLOADED)

		return
	end

	slot2_1 = getProxy(PlayerProxy)
	slot3_1 = getProxy(BayProxy)
	slot4_1 = pg.battle_cost_template[SYSTEM_SCENARIO]
	slot5_1 = slot4_1.oil_cost > 0
	slot6_1 = {}
	slot7 = 0
	slot8_1 = 0
	slot9 = 0
	slot10 = 0
	slot12 = getProxy(ChapterProxy):getActiveChapter()
	slot13 = slot12.fleet

	for slot18_1, slot19 in ipairs(slot13:getShips(false)) do
		slot6_1[#slot6_1 + 1] = slot19.id
	end

	slot15, slot16 = slot12:getFleetCost(slot13, slot0.stageId)
	slot7 = slot15.gold
	slot8_1 = slot15.oil
	slot9 = slot15.gold + slot16.gold
	slot10 = slot15.oil + slot16.oil
	slot17_1 = slot2_1:getData()

	if slot5_1 and slot17_1.oil < slot10 then
		getProxy(ChapterProxy):StopAutoFight(ChapterConst.AUTOFIGHT_STOP_REASON.OIL_LACK)

		if not ItemTipPanel.ShowOilBuyTip(slot10) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("stage_beginStage_error_noResource"))
		end

		return
	end

	slot18_1 = slot0.stageId
	slot20_1 = ys.Battle.BattleDataFunction.GetDungeonTmpDataByID(pg.expedition_data_template[slot18_1].dungeon_id).fleet_prefab

	slot1_1.ShipVertify()

	slot21_1 = nil

	if slot12:getPlayType() == ChapterConst.TypeExtra then
		slot21_1 = true
	end

	slot22_1 = slot12:GetExtraCostRate()

	BeginStageCommand.SendRequest(SYSTEM_SCENARIO, slot6_1, {
		slot18_1
	}, function (slot0)
		local slot1, slot7
		if slot5_1 then
			slot17_1:consume({
				gold = 0,
				oil = slot8_1
			})
		end

		if slot4_1.enter_energy_cost > 0 and not slot21_1 then
			slot1 = pg.gameset.battle_consume_energy.key_value * slot22_1

			for slot5, slot6 in ipairs(slot6_1) do
				slot7 = slot3_1:getShipById(slot6)

				if slot7 then
					slot7:cosumeEnergy(slot1)
					slot3_1:updateShip(slot7)
				end
			end
		end

		slot1 = slot2_1

		slot1:updatePlayer(slot17_1)
		slot1_1:sendNotification(GAME.BEGIN_STAGE_DONE, {
			prefabFleet = slot20_1,
			stageId = slot18_1,
			system = SYSTEM_SCENARIO,
			token = slot0.key,
			exitCallback = slot0.exitCallback
		})
	end, function (slot0)
		slot1_1:RequestFailStandardProcess(slot0)
		getProxy(ChapterProxy):StopAutoFight(ChapterConst.AUTOFIGHT_STOP_REASON.UNKNOWN)
	end)
end

slot0.Exit = function(slot0_1, slot1_1)
	local slot2, slot3, slot6, slot8, slot11, slot14, slot15, slot16, slot18, slot22, slot23, slot4_1, slot5_1, slot7_1, slot9_1, slot10_1, slot17_1
	if slot1_1.CheaterVertify() then
		return
	end

	slot2 = pg.battle_cost_template[SYSTEM_SCENARIO]
	slot3 = getProxy(FleetProxy)
	slot4_1 = getProxy(ChapterProxy)
	slot5_1 = slot0_1.statistics._battleScore
	slot6 = 0
	slot7_1 = 0
	slot8 = {}
	slot9_1 = slot4_1:getActiveChapter()
	slot10_1 = slot9_1:getPlayType() == ChapterConst.TypeExtra
	slot11 = slot9_1.fleet

	for slot16, slot17_1 in ipairs(slot11:getShips(true)) do
		table.insert(slot8, slot17_1)
	end

	slot14, slot15 = slot9_1:getFleetCost(slot11, slot0_1.stageId)
	slot6 = slot15.gold
	slot7_1 = slot15.oil
	slot16 = slot9_1:GetExtraCostRate()

	if slot0_1.statistics.submarineAid then
		slot17_1 = slot9_1:GetSubmarineFleet()

		if slot17_1 then
			slot18 = 0
			slot22 = TeamType.Submarine
			slot23 = true

			for slot22, slot23 in ipairs(slot17_1:getShipsByTeam(slot22, slot23)) do
				if slot0_1.statistics[slot23.id] then
					table.insert(slot8, slot23)

					slot18 = slot18 + slot23:getEndBattleExpend()
				end
			end

			if slot10_1 then
				slot18 = 0
			end

			slot7_1 = slot7_1 + math.min(slot18, slot9_1:GetLimitOilCost(true)) * slot16
		else
			originalPrint("finish stage error: can not find submarine fleet.")
		end
	end

	slot17_1 = ys.Battle.BattleConst.BattleScore.C < slot5_1

	slot9_1:writeBack(slot17_1, slot0_1)
	slot4_1:updateChapter(slot9_1)
	slot1_1:SendRequest(slot1_1.GeneralPackage(slot0_1, slot8), function (slot0)
		local slot1, slot2, slot3, slot5, slot6, slot7, slot4_2
		slot1_1.addShipsExp(slot0.ship_exp_list, slot0_1.statistics, true)

		slot1 = slot1_1.GenerateCommanderExp(slot0, slot4_1:getActiveChapter().fleet, slot9_1:GetSubmarineFleet())
		slot0_1.statistics.mvpShipID = slot0.mvp
		slot2, slot3 = slot1_1:GeneralLoot(slot0)

		slot1_1.GeneralPlayerCosume(SYSTEM_SCENARIO, slot17_1, slot7_1, slot0.player_exp, slot10_1)

		slot4_2 = {
			system = SYSTEM_SCENARIO,
			statistics = slot0_1.statistics,
			score = slot5_1,
			drops = slot2,
			commanderExps = slot1,
			result = slot0.result,
			extraDrops = slot3,
			exitCallback = slot0_1.exitCallback
		}

		slot4_1:updateActiveChapterShips()

		slot5 = slot4_1:getActiveChapter()

		slot5:writeDrops(slot2)
		slot4_1:updateChapter(slot5)

		if PlayerConst.CanDropItem(slot2) then
			slot6 = {}

			for slot10, slot11 in ipairs(slot2) do
				table.insert(slot6, slot11)
			end

			for slot10, slot11 in ipairs(slot3) do
				slot11.riraty = true

				table.insert(slot6, slot11)
			end

			slot7 = getProxy(ChapterProxy):getActiveChapter(true)

			if slot7 then
				if slot7:isLoop() then
					getProxy(ChapterProxy):AddExtendChapterDataArray(slot7.id, "TotalDrops", slot6)
				end

				slot7:writeDrops(slot6)
			end
		end

		slot6 = slot4_1:getLastUnlockMap().id
		slot7 = slot4_1:getLastUnlockMap().id

		if Map.lastMap and slot7 ~= slot6 and slot6 < slot7 then
			Map.autoNextPage = true
		end

		slot1_1:sendNotification(GAME.CHAPTER_BATTLE_RESULT_REQUEST, {
			callback = function ()
				slot1_1:sendNotification(GAME.FINISH_STAGE_DONE, slot4_2)
			end
		})
	end)
end

slot0.GetPreloadList = function(slot0)
	local slot1, slot3, slot4, slot5, slot6, slot10
	slot1 = {}
	slot2 = nil
	slot3 = getProxy(ChapterProxy)
	slot4 = slot3:getActiveChapter()
	slot5 = ys.Battle.BattleResourceManager.GetInstance()
	slot6 = slot4.fleet

	for slot11, slot12 in ipairs(slot6:getShips(false)) do
		table.insert(slot1, slot12)
	end

	slot8, slot9 = slot4:getFleetBattleBuffs(slot6)
	slot10 = slot3.GetChapterAuraBuffs(slot4)

	for slot15, slot16 in pairs(slot3.GetChapterAidBuffs(slot4)) do
		for slot20, slot21 in ipairs(slot16) do
			table.insert(slot10, slot21)
		end
	end

	slot12, slot13 = slot3.getSubAidFlag(slot4, slot0.stageId)

	if slot12 == true or slot12 > 0 then
		for slot18, slot19 in ipairs(slot13:getShipsByTeam(TeamType.Submarine, false)) do
			table.insert(slot1, slot19)
		end

		slot15, slot16 = slot4:getFleetBattleBuffs(slot13)

		for slot20, slot21 in ipairs(slot15) do
			table.insert(slot8, slot21)
		end

		for slot20, slot21 in ipairs(slot16) do
			table.insert(slot9, slot21)
		end
	end

	slot14, slot15 = slot5.GetPlayerShipResource(slot1, slot0.system)

	for slot19, slot20 in ipairs(slot5.GetCommanderBuffRes(slot9)) do
		table.insert(slot14, slot20)
	end

	for slot19, slot20 in ipairs(slot5.GetResFromBuffIDList(slot8)) do
		table.insert(slot14, slot20)
	end

	for slot19, slot20 in ipairs(slot5.GetResFromBuffList(slot10)) do
		table.insert(slot14, slot20)
	end

	return slot14, slot15
end

return slot0

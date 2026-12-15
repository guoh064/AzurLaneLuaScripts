local slot0_0
slot0_0 = class("BattleGateGuild")
ys.Battle.BattleGateGuild = slot0_0
slot0_0.__name = "BattleGateGuild"

slot0_0.Entrance = function(slot0, slot1_1)
	local slot5, slot7, slot3_1, slot4_1, slot8_1
	slot3_1 = getProxy(PlayerProxy):getRawData()

	if slot3_1.oil < pg.guildset.use_oil.key_value then
		pg.TipsMgr.GetInstance():ShowTips(i18n("stage_beginStage_error_noResource"))

		return
	end

	slot4_1 = slot0_0.GetGuildBossMission()
	slot5 = slot4_1:GetMyShipIds()
	slot7 = {}

	for slot11, slot12 in ipairs(slot4_1:GetShipsSplitByUserID()) do
		table.insert(slot7, {
			ship_id = slot12.shipID,
			user_id = slot12.userID
		})
	end

	slot8_1 = slot4_1:GetStageID()

	BeginStageCommand.SendRequest(SYSTEM_GUILD, slot5, {
		slot8_1
	}, function (slot0)
		local slot2, slot3
		slot2 = getProxy(GuildProxy)
		slot3 = slot2:getData()

		slot3:getMemberById(slot3_1.id):AddLiveness(pg.guildset.operation_boss_guild_active.key_value)
		slot2:updateGuild(slot3)
		slot1_1:sendNotification(GAME.BEGIN_STAGE_DONE, {
			prefabFleet = {},
			bossId = slot4_1.id,
			actId = slot4_1.id,
			stageId = slot8_1,
			system = SYSTEM_GUILD,
			token = slot0.key
		})
	end, function (slot0)
		slot1_1:RequestFailStandardProcess(slot0)
	end, slot7)
end

slot0_0.Exit = function(slot0_1, slot1_1)
	local slot2, slot5, slot8, slot10, slot12, slot17, slot3_1, slot4_1, slot6_1, slot7_1, slot11_1
	slot2 = getProxy(FleetProxy)
	slot3_1 = slot0_1.statistics._battleScore
	slot4_1 = pg.guildset.use_oil.key_value
	slot5 = {}
	slot6_1 = slot0_0.GetGuildBossMission()
	slot7_1 = slot6_1:GetMainFleet()
	slot8 = {}

	for slot12, slot13 in pairs(slot7_1:getCommanders()) do
		table.insert(slot8, slot13.id)
	end

	for slot13, slot14 in ipairs(slot7_1:GetShips()) do
		table.insert(slot5, slot14.ship)
	end

	if slot0_1.statistics.submarineAid then
		slot10 = slot6_1:GetSubFleet()

		if slot10 then
			for slot15, slot16 in ipairs(slot10:GetShips()) do
				slot17 = slot16.ship

				if slot0_1.statistics[slot17.id] then
					table.insert(slot5, slot17)
				end
			end

			for slot15, slot16 in pairs(slot10:getCommanders()) do
				table.insert(slot8, slot16.id)
			end
		else
			originalPrint("finish stage error: can not find submarin fleet.")
		end
	end

	slot10 = 0
	slot11_1 = 0

	for slot15, slot16 in ipairs(slot5) do
		slot17 = slot0_1.statistics[slot16.id]

		if slot10 < slot17.output then
			slot11_1 = slot16.id
			slot10 = slot17.output
		end
	end

	slot12 = slot0_0.GeneralPackage(slot0_1, slot5)
	slot12.commander_id_list = slot8

	slot0_0.SendRequest(slot1_1, slot12, function (slot0)
		local slot1, slot2, slot4
		slot0_1.statistics.mvpShipID = slot11_1
		slot1, slot2 = slot1_1:GeneralLoot(slot0)
		slot4 = slot1_1.GenerateCommanderExp(slot0, slot7_1, slot6_1:GetSubFleet())

		slot0_0.GeneralPlayerCosume(SYSTEM_GUILD, ys.Battle.BattleConst.BattleScore.C < slot3_1, slot4_1, slot0.player_exp, exFlag)
		slot0_0.UpdateGuildBossMission()
		slot1_1:sendNotification(GAME.FINISH_STAGE_DONE, {
			system = SYSTEM_GUILD,
			statistics = slot0_1.statistics,
			score = slot3_1,
			drops = slot1,
			commanderExps = slot4,
			result = slot0.result,
			extraDrops = slot2
		})
	end)
end

slot0_0.SendRequest = function(slot0_1, slot1, slot2_1)
	local slot3
	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(40003, slot1, 40004, function (slot0)
		local slot1
		if slot0.result == 0 or slot0.result == 1030 then
			slot2_1(slot0)
		elseif slot0.result == 20 then
			slot1 = pg.MsgboxMgr.GetInstance()

			slot1:ShowMsgBox({
				hideNo = true,
				content = i18n("guild_battle_result_boss_is_death"),
				onYes = function ()
					pg.m02:sendNotification(GAME.QUIT_BATTLE)
				end
			})
		elseif slot0.result == 4 then
			pg.m02:sendNotification(GAME.QUIT_BATTLE)
		else
			slot0_1:RequestFailStandardProcess(slot0)
		end
	end)
end

slot0_0.GetGuildBossMission = function()
	slot1 = getProxy(GuildProxy):getData():GetActiveEvent()

	assert(slot1)

	slot2 = slot1:GetBossMission()

	assert(slot2)

	return slot2
end

slot0_0.UpdateGuildBossMission = function()
	slot0 = getProxy(GuildProxy)
	slot1 = slot0:getData()
	slot2 = slot1:GetActiveEvent()

	assert(slot2)

	slot3 = slot2:GetBossMission()

	assert(slot3)
	slot3:ReduceDailyCnt()
	slot0:ResetBossRankTime()
	slot0:ResetRefreshBossTime()
	slot0:updateGuild(slot1)
end

slot0_0.GeneralPlayerCosume = function(slot0, slot1, slot2, slot3, slot4)
	slot5 = getProxy(PlayerProxy)
	slot6 = slot5:getData()

	slot6:addExp(slot3)
	slot6:consume({
		gold = 0,
		oil = slot2
	})
	slot5:updatePlayer(slot6)
end

slot0_0.GeneralPackage = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot12, slot13, slot15
	slot2 = 0
	slot3 = {}
	slot4 = {}
	slot5 = slot0.system
	slot6 = slot0.stageId
	slot7 = slot0.statistics._battleScore
	slot8 = slot5 + slot6 + slot7
	slot9 = getProxy(PlayerProxy):getRawData().id

	for slot13, slot14 in ipairs(slot1) do
		slot15 = slot0.statistics[slot14.id]

		if slot15 then
			slot16 = GuildAssaultFleet.GetRealId(slot15.id)
			slot18 = math.floor(slot15.bp)
			slot19 = math.floor(slot15.output)
			slot21 = math.floor(slot15.maxDamageOnce)

			table.insert(GuildAssaultFleet.GetUserId(slot15.id) ~= slot9 and slot4 or slot3, {
				ship_id = slot16,
				hp_rest = slot18,
				damage_cause = slot19,
				damage_caused = math.max(0, math.floor(slot15.damage)),
				max_damage_once = slot21,
				ship_gear_score = math.floor(slot15.gearScore)
			})

			slot8 = slot8 + slot16 + slot18 + slot19 + slot21
			slot2 = slot2 + slot14:getShipCombatPower()
		end
	end

	slot10, slot11 = GetBattleCheckResult(slot8, slot0.token, slot0.statistics._totalTime)
	slot12 = {}

	for slot16, slot17 in ipairs(slot0.statistics._enemyInfoList) do
		table.insert(slot12, {
			enemy_id = slot17.id,
			damage_taken = slot17.damage,
			total_hp = slot17.totalHp
		})
	end

	slot13 = math.fmod(math.fmod(slot0.statistics._autoCount, 2) + slot0.statistics._autoInit, 2)

	return {
		system = slot5,
		data = slot6,
		score = slot7,
		key = slot10,
		statistics = slot3,
		otherstatistics = slot4,
		kill_id_list = slot0.statistics.kill_id_list,
		total_time = slot0.statistics._totalTime,
		bot_percentage = slot0.statistics._botPercentage,
		extra_param = slot2,
		file_check = slot11,
		enemy_info = slot12,
		data2 = {},
		auto_before = slot0.statistics._autoInit,
		auto_switch_time = slot0.statistics._autoCount,
		auto_after = slot13
	}
end

slot0_0.GetPreloadList = function(slot0)
	local slot1, slot2, slot7, slot8, slot10
	slot1 = {}
	slot2 = {}
	slot3 = nil
	slot4 = ys.Battle.BattleResourceManager.GetInstance()
	slot7 = getProxy(GuildProxy):getRawData():GetActiveEvent():GetBossMission()
	slot8 = slot7:GetMainFleet()

	for slot13, slot14 in ipairs(slot8:GetShips()) do
		if slot14 and slot14.ship then
			table.insert(slot1, slot14.ship)
		end
	end

	slot2 = slot8:BuildBattleBuffList()
	slot10 = slot7:GetSubFleet()

	for slot15, slot16 in ipairs(slot10:GetShips()) do
		if slot16 and slot16.ship then
			table.insert(slot1, slot16.ship)
		end
	end

	for slot15, slot16 in ipairs(slot10:BuildBattleBuffList()) do
		table.insert(slot2, slot16)
	end

	slot12, slot13 = slot4.GetPlayerShipResource(slot1, slot0.system)

	for slot17, slot18 in ipairs(slot4.GetCommanderBuffRes(slot2)) do
		table.insert(slot12, slot18)
	end

	return slot12, slot13
end

return slot0_0

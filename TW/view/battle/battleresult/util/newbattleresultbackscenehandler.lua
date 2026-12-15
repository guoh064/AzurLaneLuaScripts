local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0
slot0_0 = class("NewBattleResultBackSceneHandler", pm.Mediator)

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0)
	pg.m02:registerMediator(slot0)

	slot0.contextData = slot1
end

slot0_0.Execute = function(slot0)
	local slot1, slot2
	slot1 = slot0.contextData
	slot2 = slot1.system

	if slot2 == SYSTEM_DUEL then
		slot0:ExitDuelSystem(slot1)
	elseif slot2 == SYSTEM_ACT_BOSS then
		slot0:ExitActBossSystem(slot1)
	elseif slot2 == SYSTEM_ROUTINE or slot2 == SYSTEM_SUB_ROUTINE then
		slot0:ExitRoutineSystem(slot1)
	elseif slot2 == SYSTEM_SCENARIO then
		slot0:ExitScenarioSystem(slot1)
	elseif slot2 == SYSTEM_CHALLENGE then
		slot0:ExitChallengeSystem(slot1)
	elseif slot2 == SYSTEM_HP_SHARE_ACT_BOSS or slot2 == SYSTEM_BOSS_EXPERIMENT or slot2 == SYSTEM_ACT_BOSS_SP then
		slot0:ExitShareBossSystem(slot1)
	elseif slot2 == SYSTEM_WORLD_BOSS then
		slot0:ExitWorldBossSystem(slot1)
	elseif slot2 == SYSTEM_WORLD then
		slot0:ExitWorldSystem(slot1)
	elseif slot2 == SYSTEM_BOSS_RUSH or slot2 == SYSTEM_BOSS_RUSH_EX or slot2 == SYSTEM_BOSS_RUSH_COLLABRATE then
		if slot0:CheckBossRushSystem(slot1) then
			slot0:ResultRushBossSystem(slot1)
		end
	elseif slot2 == SYSTEM_LIMIT_CHALLENGE then
		slot0:ExitLimitChallengeSystem(slot1)
	elseif slot2 == SYSTEM_BOSS_SINGLE then
		slot0:ExitBossSingleSystem(slot1)
	elseif slot2 == SYSTEM_BOSS_SINGLE_VARIABLE then
		slot0:ExitBossSingleVariableSystem(slot1)
	elseif slot2 == SYSTEM_REWARD_PERFORM then
		slot0:ExitRewardPerform(slot1)
	else
		slot0:ExitCommonSystem(slot1)
	end

	getProxy(MetaCharacterProxy):clearLastMetaSkillExpInfoList()
end

slot0_0.ExitDuelSystem = function(slot0, slot1)
	local slot3
	slot3 = getProxy(ContextProxy):getContextByMediator(MilitaryExerciseMediator)

	if slot3 then
		slot3:removeChild(slot3:getContextByMediator(ExercisePreCombatMediator))
	end

	pg.m02:sendNotification(GAME.GO_BACK)
end

slot0_0.ExitActBossSystem = function(slot0, slot1)
	slot3, slot4 = getProxy(ContextProxy):getContextByMediator(ActivityBossPreCombatMediator)

	if slot3 then
		slot4:removeChild(slot3)
	end

	if getProxy(ContextProxy):getCurrentContext():getContextByMediator(ContinuousOperationMediator) then
		slot0:CheckActBossSystem(slot1)
	else
		pg.m02:sendNotification(GAME.GO_BACK)
	end
end

slot0_0.ExitRoutineSystem = function(slot0, slot1)
	local slot3
	slot3 = getProxy(ContextProxy):getContextByMediator(DailyLevelMediator)

	if slot3 then
		slot3:removeChild(slot3:getContextByMediator(PreCombatMediator))
	end

	pg.m02:sendNotification(GAME.GO_BACK)
end

slot0_0.ExitScenarioSystem = function(slot0, slot1)
	local slot3, slot4
	if slot1.needHelpMessage or slot1.score == ys.Battle.BattleConst.BattleScore.C then
		getProxy(ChapterProxy):StopAutoFight(ChapterConst.AUTOFIGHT_STOP_REASON.BATTLE_FAILED)
	end

	slot3 = getProxy(ContextProxy):getContextByMediator(LevelMediator2)

	if slot3 then
		slot4 = slot3:getContextByMediator(ChapterPreCombatMediator)

		if slot4 then
			slot3:removeChild(slot4)
		end
	end

	if ys.Battle.BattleConst.BattleScore.C < slot1.score then
		slot0:ShowExtraChapterActSocre(slot1)
	end

	getProxy(ChapterProxy):WriteBackOnExitBattleResult()
	pg.m02:sendNotification(GAME.GO_BACK)
end

slot0_0.ExitChallengeSystem = function(slot0, slot1)
	local slot3
	getProxy(ChallengeProxy):WriteBackOnExitBattleResult(slot0.contextData.score, slot0.contextData.mode)

	if not slot1.goToNext then
		slot1.goToNext = nil
		slot3 = getProxy(ContextProxy):getContextByMediator(ChallengeMainMediator)

		if slot3 then
			slot3:removeChild(slot3:getContextByMediator(ChallengePreCombatMediator))
		end
	end

	pg.m02:sendNotification(GAME.GO_BACK)
end

slot0_0.ExitShareBossSystem = function(slot0, slot1)
	slot3, slot4 = getProxy(ContextProxy):getContextByMediator(ActivityBossPreCombatMediator)

	if slot3 then
		slot4:removeChild(slot3)
	end

	pg.m02:sendNotification(GAME.GO_BACK)
end

slot0_0.ExitWorldBossSystem = function(slot0, slot1)
	local slot3, slot4
	slot3 = getProxy(ContextProxy):getContextByMediator(WorldBossMediator)
	slot4 = slot3:getContextByMediator(WorldBossFormationMediator)

	if slot4 and not slot1.isSimulate then
		slot3:removeChild(slot4)
	end

	pg.m02:sendNotification(GAME.WORLD_BOSS_BATTLE_QUIT, {
		id = slot1.bossId
	})
	pg.m02:sendNotification(GAME.GO_BACK)
end

slot0_0.ExitWorldSystem = function(slot0, slot1)
	local slot3, slot4
	slot3 = getProxy(ContextProxy):getContextByMediator(WorldMediator)
	slot4 = slot3:getContextByMediator(WorldPreCombatMediator)
	slot4 = slot4 or slot3:getContextByMediator(WorldBossInformationMediator)

	if slot4 then
		slot3:removeChild(slot4)
	end

	pg.m02:sendNotification(GAME.GO_BACK)
end

slot0_0.ResultRushBossSystem = function(slot0, slot1)
	local slot2
	slot2 = getProxy(ContextProxy)
	slot3, slot4 = slot2:getContextByMediator(BossRushPreCombatMediator)

	if slot3 then
		slot4:removeChild(slot3)
	end

	slot5, slot6 = slot2:getContextByMediator(BossRushFleetSelectMediator)

	if slot5 then
		slot6:removeChild(slot5)
	end

	if not (ys.Battle.BattleConst.BattleScore.C < slot1.score) and slot1.system == SYSTEM_BOSS_RUSH_EX then
		slot0:addSubLayers(Context.New({
			mediator = BattleFailTipMediator,
			viewComponent = BattleFailTipLayer,
			data = {
				mainShips = slot1.newMainShips,
				battleSystem = slot1.system
			},
			onRemoved = function ()
				pg.m02:sendNotification(GAME.GO_BACK)
			end
		}))

		return
	end

	pg.m02:sendNotification(GAME.BOSSRUSH_SETTLE, {
		actId = slot1.actId
	})
end

slot0_0.ExitRushBossSystem = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot1.system
	slot4 = slot1.actId
	slot5 = slot2.seriesData
	slot6 = ys.Battle.BattleConst.BattleScore.C < slot1.score
	slot7, slot8 = nil

	if slot3 == SYSTEM_BOSS_RUSH_COLLABRATE then
		slot7 = BossRushDALBattleResultMediator
		slot8 = BossRushDALBattleResultLayer
	elseif slot3 == SYSTEM_BOSS_RUSH_EX then
		slot7 = BossRushBattleResultMediator
		slot8 = BossRushConst.GetEXBattleResultLayer(slot4)
	else
		slot7 = BossRushBattleResultMediator
		slot8 = BossRushBattleResultLayer
	end

	slot0:addSubLayers(Context.New({
		mediator = slot7,
		viewComponent = slot8,
		data = {
			awards = slot2.awards,
			system = slot3,
			actId = slot4,
			seriesData = slot5,
			win = slot6,
			OnClose = slot2.callback,
			isAutoFight = slot0.contextData.isAutoFight
		}
	}), true)
	LoadContextCommand.RemoveLayerByMediator(NewBattleResultMediator)
end

slot0_0.ExitLimitChallengeSystem = function(slot0, slot1)
	local slot3, slot4
	slot3 = getProxy(ContextProxy):getContextByMediator(LimitChallengeMediator)

	if slot3 then
		slot4 = slot3:getContextByMediator(LimitChallengePreCombatMediator)

		if slot4 then
			slot3:removeChild(slot4)
		end
	end

	pg.m02:sendNotification(GAME.GO_BACK)
end

slot0_0.ExitBossSingleSystem = function(slot0, slot1)
	slot3, slot4 = getProxy(ContextProxy):getContextByMediator(BossSinglePreCombatMediator)

	if slot3 then
		slot5 = slot4:removeChild(slot3)
	end

	if getProxy(ContextProxy):getCurrentContext():getContextByMediator(BossSingleContinuousOperationMediator) then
		slot0:CheckBossSingleSystem(slot1)
	else
		pg.m02:sendNotification(GAME.GO_BACK)
	end
end

slot0_0.ExitBossSingleVariableSystem = function(slot0, slot1)
	slot3, slot4 = getProxy(ContextProxy):getContextByMediator(BossSinglePreCombatMediator)

	if slot3 then
		slot5 = slot4:removeChild(slot3)
	end

	if getProxy(ContextProxy):getCurrentContext():getContextByMediator(BossSingleContinuousOperationMediator) then
		slot0:CheckBossSingleSystem(slot1)
	else
		pg.m02:sendNotification(GAME.GO_BACK)
	end
end

slot0_0.ExitRewardPerform = function(slot0, slot1)
	slot3, slot4 = getProxy(ContextProxy):getContextByMediator(BossSinglePreCombatLiteMediator)

	if slot3 then
		slot5 = slot4:removeChild(slot3)
	end

	pg.m02:sendNotification(GAME.GO_BACK)
end

slot0_0.ExitCommonSystem = function(slot0, slot1)
	local slot3, slot4
	slot3 = getProxy(ContextProxy):getContextByMediator(LevelMediator2)

	if slot3 then
		slot4 = slot3:getContextByMediator(PreCombatMediator)

		if slot4 then
			slot3:removeChild(slot4)
		end
	end

	pg.m02:sendNotification(GAME.GO_BACK)
end

slot1_0 = function()
	local slot2
	slot2 = {}

	for slot6, slot7 in ipairs(getProxy(ActivityProxy):getActivitiesByType(ActivityConst.ACTIVITY_TYPE_EXTRA_CHAPTER_RANK)) do
		if slot7 and not slot7:isEnd() then
			table.insert(slot2, slot7)
		end
	end

	return slot2
end

slot0_0.ShowExtraChapterActSocre = function(slot0, slot1)
	local slot3, slot11, slot14, slot15, slot16, slot17
	slot3 = getProxy(ChapterProxy):getActiveChapter()

	for slot8, slot9 in ipairs(slot1_0()) do
		slot11 = slot1.stageId

		if slot9:getConfig("config_data")[1] == slot11 and slot3:IsEXChapter() then
			slot14, slot15 = ActivityLevelConst.getExtraChapterSocre(slot11, math.floor(slot1.statistics._totalTime), ActivityLevelConst.getShipsPower(slot1.prefabFleet or slot1.oldMainShips), slot9)
			slot16 = slot15 < slot14 and i18n("extra_chapter_record_updated") or i18n("extra_chapter_record_not_updated")

			if slot15 < slot14 then
				slot9.data1 = slot14

				getProxy(ActivityProxy):updateActivity(slot9)

				slot15 = slot14
			end

			slot17 = pg.MsgboxMgr.GetInstance()

			slot17:ShowMsgBox({
				hideNo = true,
				content = i18n("extra_chapter_socre_tip", slot14, slot15, slot16)
			})
		end
	end
end

slot2_0 = function(slot0)
	local slot1, slot4, slot6, slot8, slot9, slot7_1
	slot1 = getProxy(ActivityProxy):getActivityById(slot0.actId)
	slot4 = slot1:IsOilLimit(slot0.stageId)
	slot6 = getProxy(FleetProxy):getActivityFleets()[slot0.actId]
	slot7_1 = 0
	slot8 = pg.activity_event_worldboss[slot1:getConfig("config_id")].use_oil_limit[slot0.mainFleetId]

	slot9 = function(slot0, slot1)
		local slot2
		slot2 = slot0:GetCostSum().oil

		if slot1 > 0 then
			slot2 = math.min(slot2, slot1)
		end

		slot7_1 = slot7_1 + slot2
	end

	slot9(slot6[slot0.mainFleetId], slot4 and slot8[1] or 0)
	slot9(slot6[slot0.mainFleetId + 10], slot4 and slot8[2] or 0)

	return slot7_1
end

slot3_0 = function(slot0, slot1)
	local slot2, slot4
	slot2 = getProxy(ContextProxy):getCurrentContext():getContextByMediator(ContinuousOperationMediator)
	slot4 = getProxy(ChapterProxy):PopActBossRewards()

	LoadContextCommand.LoadLayerOnTopContext(Context.New({
		mediator = ActivityBossTotalRewardPanelMediator,
		viewComponent = ActivityBossTotalRewardPanel,
		data = {
			onClose = function ()
				pg.m02:sendNotification(GAME.GO_BACK)
			end,
			stopReason = slot1,
			rewards = slot4,
			isAutoFight = slot2 and slot2.data.autoFlag or nil,
			continuousBattleTimes = slot0.continuousBattleTimes,
			totalBattleTimes = slot0.totalBattleTimes
		}
	}))
end

slot4_0 = function(slot0, slot1)
	local slot2, slot4
	slot2 = getProxy(ContextProxy):getCurrentContext():getContextByMediator(BossSingleContinuousOperationMediator)
	slot4 = getProxy(ChapterProxy):PopBossSingleRewards()

	LoadContextCommand.LoadLayerOnTopContext(Context.New({
		mediator = BossSingleTotalRewardPanelMediator,
		viewComponent = BossSingleTotalRewardPanel,
		data = {
			onConfirm = function ()
				pg.m02:sendNotification(GAME.GO_BACK)
			end,
			onClose = function ()
				local slot0
				slot0 = getProxy(ContextProxy):getContextByMediator(ClueMapMediator)

				if slot0 then
					slot0.cleanChild = true

					warning("ClueMapMediator")
				end

				slot0 = getProxy(ContextProxy):getContextByMediator(BossSinglePreCombatMediator)

				if slot0 then
					slot0.skipBack = true

					warning("BossSinglePreCombatMediator")
				end

				pg.m02:sendNotification(GAME.GO_BACK)
			end,
			stopReason = slot1,
			rewards = slot4,
			isAutoFight = slot2 and slot2.data.autoFlag or nil,
			continuousBattleTimes = slot0.continuousBattleTimes,
			totalBattleTimes = slot0.totalBattleTimes
		}
	}))
end

slot5_0 = function()
	local slot1, slot2, slot0_1
	slot0_1 = pg.GuildMsgBoxMgr.GetInstance()

	if slot0_1:GetShouldShowBattleTip() then
		slot1 = getProxy(GuildProxy)
		slot2 = slot1
		slot1 = slot1.getRawData(slot2)
		slot2 = slot1 and slot1:getWeeklyTask()

		if slot2 and slot2.id ~= 0 then
			slot0_1:SubmitTask(function (slot0, slot1)
				if slot1 then
					slot0_1:CancelShouldShowBattleTip()
				end
			end)
		end
	end
end

slot0_0.CheckActBossSystem = function(slot0, slot1)
	local slot2, slot5, slot6, slot7
	pg.m02:sendNotification(ContinuousOperationMediator.CONTINUE_OPERATION)

	if getProxy(PlayerProxy):getRawData().oil < slot2_0(slot1) then
		slot3_0(slot1, i18n("multiple_sorties_stop_reason1"))

		return
	end

	if getProxy(PlayerProxy):getRawData():getMaxShipBag() <= getProxy(BayProxy):getShipCount() then
		slot3_0(slot1, i18n("multiple_sorties_stop_reason3"))

		return
	end

	slot2 = getProxy(FleetProxy)
	slot5 = _.map(_.values(slot2:getActivityFleets()[slot1.actId][slot1.mainFleetId].ships), function (slot0)
		local slot1
		slot1 = getProxy(BayProxy):getShipById(slot0)

		if slot1 and slot1.energy == Ship.ENERGY_LOW then
			return slot1
		end
	end)

	if #slot5 > 0 then
		slot3_0(slot1, i18n("multiple_sorties_stop_reason2", Fleet.DEFAULT_NAME_BOSS_ACT[slot1.mainFleetId], table.concat(_.map(slot5, function (slot0)
			return "「" .. slot0:getConfig("name") .. "」"
		end), "")))

		return
	end

	if slot1.statistics._battleScore <= ys.Battle.BattleConst.BattleScore.C then
		slot3_0(slot1, i18n("multiple_sorties_stop_reason4"))

		return
	end

	slot5_0()

	slot6 = getProxy(ContextProxy)
	slot7 = getProxy(ContextProxy):getCurrentContext():getContextByMediator(ContinuousOperationMediator)

	if slot7 and not slot7.data.autoFlag then
		slot3_0(slot1)

		return
	end

	if slot1.continuousBattleTimes < 1 then
		slot3_0(slot1)

		return
	end

	pg.m02:sendNotification(NewBattleResultMediator.ON_COMPLETE_BATTLE_RESULT)
end

slot0_0.ContinuousBossRush = function(slot0, slot1, slot2, slot3, slot4, slot5, slot6)
	pg.m02:sendNotification(GAME.BEGIN_STAGE, {
		system = slot1,
		actId = slot2,
		continuousBattleTimes = slot5,
		totalBattleTimes = slot6,
		curIndex = slot3 - 1,
		maxIndex = #slot4
	})
end

slot0_0.CheckBossRushSystem = function(slot0, slot1)
	local slot2, slot3, slot4, slot6, slot7, slot8, slot9, slot10, slot11
	slot2 = getProxy(ContextProxy)
	slot3 = ys.Battle.BattleConst.BattleScore.C < slot1.score
	slot4 = slot1.actId
	slot6 = getProxy(ActivityProxy):getActivityById(slot4):GetSeriesData()

	assert(slot6)

	slot7 = slot6:GetStaegLevel() + 1
	slot8 = slot6:GetExpeditionIds()

	if slot2:getCurrentContext():getContextByMediator(ContinuousOperationMediator) then
		slot5_0()
	end

	slot9 = slot2:getCurrentContext():getContextByMediator(ContinuousOperationMediator)
	slot10 = not slot9 or slot9.data.autoFlag
	slot11 = not slot3 or slot7 > #slot8 or not slot10
	slot0.contextData.isAutoFight = slot10

	if not slot11 then
		slot0:ContinuousBossRush(slot1.system, slot4, slot7, slot8, slot1.continuousBattleTimes, slot1.totalBattleTimes)
	end

	return slot11
end

slot6_0 = function(slot0)
	local slot1, slot3, slot5, slot7, slot6_1
	slot1 = getProxy(ActivityProxy):getActivityById(slot0.actId)
	slot3 = slot1:GetEnemyDataByStageId(slot0.stageId):GetOilLimit()
	slot5 = getProxy(FleetProxy):getActivityFleets()[slot0.actId]
	slot6_1 = 0

	slot7 = function(slot0, slot1)
		local slot2
		slot2 = slot0:GetCostSum().oil

		if slot1 > 0 then
			slot2 = math.min(slot2, slot1)
		end

		slot6_1 = slot6_1 + slot2
	end

	slot7(slot5[slot0.mainFleetId], slot3[1] or 0)
	slot7(slot5[slot0.mainFleetId + (slot1:getConfig("type") == ActivityConst.ACTIVITY_TYPE_BOSSSINGLE_VARIABLE and Fleet.MEGA_SUBMARINE_FLEET_OFFSET or 10)], slot3[2] or 0)

	return slot6_1
end

slot0_0.CheckBossSingleSystem = function(slot0, slot1)
	local slot2, slot5, slot6, slot7
	pg.m02:sendNotification(BossSingleContinuousOperationMediator.CONTINUE_OPERATION)

	if getProxy(PlayerProxy):getRawData().oil < slot6_0(slot1) then
		slot4_0(slot1, i18n("multiple_sorties_stop_reason1"))

		return
	end

	if getProxy(PlayerProxy):getRawData():getMaxShipBag() <= getProxy(BayProxy):getShipCount() then
		slot4_0(slot1, i18n("multiple_sorties_stop_reason3"))

		return
	end

	slot2 = getProxy(FleetProxy)
	slot5 = _.map(_.values(slot2:getActivityFleets()[slot1.actId][slot1.mainFleetId].ships), function (slot0)
		local slot1
		slot1 = getProxy(BayProxy):getShipById(slot0)

		if slot1 and slot1.energy == Ship.ENERGY_LOW then
			return slot1
		end
	end)

	if #slot5 > 0 then
		slot4_0(slot1, i18n("multiple_sorties_stop_reason2", Fleet.DEFAULT_NAME_BOSS_SINGLE_VARIABLE_ACT[slot1.mainFleetId], table.concat(_.map(slot5, function (slot0)
			return "「" .. slot0:getConfig("name") .. "」"
		end), "")))

		return
	end

	if slot1.statistics._battleScore <= ys.Battle.BattleConst.BattleScore.C then
		slot4_0(slot1, i18n("multiple_sorties_stop_reason4"))

		return
	end

	slot5_0()

	slot6 = getProxy(ContextProxy)
	slot7 = getProxy(ContextProxy):getCurrentContext():getContextByMediator(BossSingleContinuousOperationMediator)

	if slot7 and not slot7.data.autoFlag then
		slot4_0(slot1)

		return
	end

	if slot1.continuousBattleTimes < 1 then
		slot4_0(slot1)

		return
	end

	pg.m02:sendNotification(NewBattleResultMediator.ON_COMPLETE_BATTLE_RESULT)
end

slot7_0 = function(slot0, slot1)
	slot2 = getProxy(ActivityProxy):getActivityById(slot0)
	slot6 = getProxy(PlayerProxy):getRawData():getResource(pg.activity_event_worldboss[slot2:getConfig("config_id")].ticket)

	if slot2:GetStageBonus(slot1) == 0 and getProxy(SettingsProxy):isTipActBossExchangeTicket() == 1 and slot6 > 0 then
		return true
	end

	return false
end

slot8_0 = function(slot0)
	pg.m02:sendNotification(GAME.BEGIN_STAGE, {
		stageId = slot0.stageId,
		mainFleetId = slot0.mainFleetId,
		system = slot0.system,
		actId = slot0.actId,
		rivalId = slot0.rivalId,
		continuousBattleTimes = slot0.continuousBattleTimes,
		variableBuffList = slot0.variableBuffList,
		totalBattleTimes = slot0.totalBattleTimes,
		useVariableTicket = slot0.useVariableTicket
	})
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.BOSSRUSH_SETTLE_DONE,
		ContinuousOperationMediator.ON_REENTER,
		BossSingleContinuousOperationMediator.ON_REENTER
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.BOSSRUSH_SETTLE_DONE then
		slot0:ExitRushBossSystem(slot0.contextData, slot3)
	elseif slot2 == ContinuousOperationMediator.ON_REENTER then
		if not slot3.autoFlag then
			slot3_0(slot0.contextData)

			return
		end

		if slot7_0(slot0.contextData.actId, slot0.contextData.stageId) then
			pg.m02:sendNotification(GAME.ACT_BOSS_EXCHANGE_TICKET, {
				stageId = slot0.contextData.stageId
			})
		else
			slot8_0(slot0.contextData)
		end
	elseif slot2 == BossSingleContinuousOperationMediator.ON_REENTER then
		if not slot3.autoFlag then
			slot4_0(slot0.contextData)

			return
		end

		slot8_0(slot0.contextData)
	end
end

slot0_0.addSubLayers = function(slot0, slot1, slot2, slot3)
	local slot6
	assert(isa(slot1, Context), "should be an instance of Context")

	slot6 = getProxy(ContextProxy):getCurrentContext():getContextByMediator(NewBattleResultMediator)

	if slot2 then
		while slot6.parent do
			slot6 = slot6.parent
		end
	end

	slot0:sendNotification(GAME.LOAD_LAYERS, {
		parentContext = slot6,
		context = slot1,
		callback = slot3
	})
end

slot0_0.Dispose = function(slot0)
	pg.m02:removeMediator(slot0.__cname)
end

return slot0_0

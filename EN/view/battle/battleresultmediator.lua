local slot0_0
slot0_0 = class("BattleResultMediator", import("..base.ContextMediator"))
slot0_0.ON_BACK_TO_LEVEL_SCENE = "BattleResultMediator.ON_BACK_TO_LEVEL_SCENE"
slot0_0.ON_BACK_TO_DUEL_SCENE = "BattleResultMediator.ON_BACK_TO_DUEL_SCENE"
slot0_0.ON_GO_TO_TASK_SCENE = "BattleResultMediator.ON_GO_TO_TASK_SCENE"
slot0_0.GET_NEW_SHIP = "BattleResultMediator.GET_NEW_SHIP"
slot0_0.ON_GO_TO_MAIN_SCENE = "BattleResultMediator.ON_GO_TO_MAIN_SCENE"
slot0_0.ON_NEXT_CHALLENGE = "BattleResultMediator.ON_NEXT_CHALLENGE"
slot0_0.ON_CHALLENGE_RANK = "BattleResultMediator:ON_CHALLENGE_RANK"
slot0_0.ON_CHALLENGE_SHARE = "BattleResultMediator:ON_CHALLENGE_SHARE"
slot0_0.ON_CHALLENGE_DEFEAT_SCENE = "BattleResultMediator:ON_CHALLENGE_DEFEAT_SCENE"
slot0_0.DIRECT_EXIT = "BattleResultMediator:DIRECT_EXIT"
slot0_0.REENTER_STAGE = "BattleResultMediator:REENTER_STAGE"
slot0_0.OPEN_FAIL_TIP_LAYER = "BattleResultMediator:OPEN_FAIL_TIP_LAYER"
slot0_0.PRE_BATTLE_FAIL_EXIT = "BattleResultMediator:PRE_BATTLE_FAIL_EXIT"
slot0_0.ON_ENTER_BATTLE_RESULT = "BattleResultMediator:ON_ENTER_BATTLE_RESULT"
slot0_0.SET_SKIP_FLAG = "BattleResultMediator:SET_SKIP_FLAG"
slot0_0.ON_COMPLETE_BATTLE_RESULT = "BattleResultMediator:ON_COMPLETE_BATTLE_RESULT"

slot0_0.register = function(slot0_1)
	local slot2, slot3, slot4, slot5, slot6, slot9, slot10, slot11, slot12, slot13, slot14, slot7_1, slot8_1
	slot2 = getProxy(PlayerProxy):getData()
	slot3 = getProxy(FleetProxy)
	slot4 = getProxy(BayProxy)
	slot5 = getProxy(ChapterProxy)
	slot6 = getProxy(ActivityProxy)
	slot7_1 = slot0_1.contextData.system

	if slot7_1 == SYSTEM_DUEL then
		slot8_1 = getProxy(MilitaryExerciseProxy)
		slot9 = slot8_1:getPreRivalById(slot0_1.contextData.rivalId)

		assert(slot9, "should exist rival--" .. slot0_1.contextData.rivalId)
		slot0_1.viewComponent:setRivalVO(slot9)
		slot0_1.viewComponent:setRank(slot2, slot8_1:getSeasonInfo())
	elseif slot7_1 == SYSTEM_CHALLENGE then
		slot8_1 = getProxy(ChallengeProxy)

		slot0_1.viewComponent:setChallengeInfo(slot8_1:getUserChallengeInfo(slot0_1.contextData.mode), slot8_1:userSeaonExpire(slot0_1.contextData.mode))
	else
		if slot7_1 == SYSTEM_SCENARIO or slot7_1 == SYSTEM_ROUTINE or slot7_1 == SYSTEM_ACT_BOSS or slot7_1 == SYSTEM_BOSS_SINGLE or slot7_1 == SYSTEM_BOSS_SINGLE_VARIABLE or slot7_1 == SYSTEM_HP_SHARE_ACT_BOSS or slot7_1 == SYSTEM_SUB_ROUTINE or slot7_1 == SYSTEM_WORLD then
			slot10 = slot0_1.viewComponent

			slot10:setExpBuff(_.detect(BuffHelper.GetBuffsByActivityType(ActivityConst.ACTIVITY_TYPE_BUFF), function (slot0)
				return slot0:getConfig("benefit_type") == "rookie_battle_exp"
			end), slot6:getBuffShipList())
		end

		slot0_1.viewComponent:setPlayer(slot2)
	end

	slot8_1 = nil

	if slot7_1 == SYSTEM_SCENARIO then
		slot8_1 = {}
		slot9 = nil

		if slot7_1 == SYSTEM_SCENARIO then
			slot9 = slot5:getActiveChapter()
		end

		slot10 = slot9.fleet
		slot12 = slot10[TeamType.Vanguard]

		for slot16, slot17 in ipairs(slot10[TeamType.Main]) do
			table.insert(slot8_1, slot17)
		end

		for slot16, slot17 in ipairs(slot12) do
			table.insert(slot8_1, slot17)
		end

		slot13 = _.detect(slot9.fleets, function (slot0)
			return slot0:getFleetType() == FleetType.Submarine
		end)

		if slot13 then
			for slot18, slot19 in ipairs(slot13:getShipsByTeam(TeamType.Submarine, true)) do
				table.insert(slot8_1, slot19)
			end
		end

		slot0_1.viewComponent:SetSkipFlag(slot5:GetChapterAutoFlag(slot9.id) == 1)
	elseif slot7_1 == SYSTEM_WORLD then
		slot8_1 = {}
		slot9 = nowWorld()
		slot10 = slot9:GetActiveMap()
		slot11 = slot10:GetFleet()
		slot13 = slot11:GetTeamShipVOs(TeamType.Vanguard, true)

		for slot17, slot18 in ipairs(slot11:GetTeamShipVOs(TeamType.Main, true)) do
			table.insert(slot8_1, slot18)
		end

		for slot17, slot18 in ipairs(slot13) do
			table.insert(slot8_1, slot18)
		end

		slot14 = slot10:GetSubmarineFleet()

		if slot14 then
			for slot19, slot20 in ipairs(slot14:GetTeamShipVOs(TeamType.Submarine, true)) do
				table.insert(slot8_1, slot20)
			end
		end

		slot0_1.viewComponent:SetSkipFlag(slot9.isAutoFight)
	elseif slot7_1 == SYSTEM_CHALLENGE then
		slot0_1:bind(slot0_0.ON_CHALLENGE_SHARE, function (slot0)
			slot0_1:addSubLayers(Context.New({
				mediator = ChallengeShareMediator,
				viewComponent = ChallengeShareLayer,
				data = {
					mode = slot0_1.contextData.mode
				}
			}))
		end)
		slot0_1:bind(slot0_0.ON_CHALLENGE_DEFEAT_SCENE, function (slot0, slot1)
			slot0_1:addSubLayers(Context.New({
				mediator = ChallengePassedMediator,
				viewComponent = ChallengePassedLayer,
				data = {
					mode = slot0_1.contextData.mode
				},
				onRemoved = slot1.callback
			}))
		end)
	elseif slot7_1 == SYSTEM_WORLD_BOSS then
		slot8_1 = getProxy(BayProxy):getShipsByFleet(nowWorld():GetBossProxy():GetFleet(slot0_1.contextData.bossId))

		slot0_1.viewComponent:setTitle(slot0_1.contextData.name)
	elseif slot7_1 == SYSTEM_DODGEM then
		-- Nothing
	elseif slot7_1 == SYSTEM_SUBMARINE_RUN then
		-- Nothing
	elseif slot7_1 == SYSTEM_REWARD_PERFORM then
		-- Nothing
	elseif slot7_1 == SYSTEM_AIRFIGHT then
		-- Nothing
	elseif slot7_1 == SYSTEM_CARDPUZZLE then
		-- Nothing
	elseif slot7_1 == SYSTEM_HP_SHARE_ACT_BOSS or slot7_1 == SYSTEM_ACT_BOSS or slot7_1 == SYSTEM_BOSS_SINGLE or slot7_1 == SYSTEM_BOSS_SINGLE_VARIABLE or slot7_1 == SYSTEM_BOSS_EXPERIMENT then
		slot9 = slot0_1.contextData.actId

		if slot7_1 == SYSTEM_HP_SHARE_ACT_BOSS then
			slot0_1.viewComponent:setActId(slot9)
		end

		slot10 = slot3:getActivityFleets()[slot9]
		slot8_1 = slot4:getShipsByFleet(slot10[slot0_1.contextData.mainFleetId])

		for slot17, slot18 in ipairs(slot4:getShipsByFleet(slot10[slot0_1.contextData.mainFleetId + 10])) do
			table.insert(slot8_1, slot18)
		end
	elseif slot7_1 == SYSTEM_GUILD then
		slot8_1 = {}
		slot11 = getProxy(GuildProxy):getData():GetActiveEvent():GetBossMission()

		for slot16, slot17 in ipairs(slot11:GetMainFleet():GetShips()) do
			table.insert(slot8_1, slot17.ship)
		end

		for slot17, slot18 in ipairs(slot11:GetSubFleet():GetShips()) do
			table.insert(slot8_1, slot18.ship)
		end
	elseif slot7_1 == SYSTEM_BOSS_RUSH or slot7_1 == SYSTEM_BOSS_RUSH_EX or slot7_1 == SYSTEM_BOSS_RUSH_COLLABRATE then
		slot9 = slot0_1.contextData.actId
		slot11 = getProxy(ActivityProxy):getActivityById(slot9):GetSeriesData()

		assert(slot11)

		slot8_1 = slot4:getShipsByFleet(slot3:getActivityFleets()[slot9][slot11:GetStageFleets(slot11:GetMode(), slot11:GetStaegLevel())])
	else
		slot8_1 = slot4:getShipsByFleet(slot3:getFleetById(slot0_1.contextData.mainFleetId))
	end

	slot9 = slot0_1.viewComponent

	slot9:setShips(slot8_1)
	slot0_1:bind(slot0_0.ON_BACK_TO_LEVEL_SCENE, function (slot0, slot1)
		local slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot16, slot17, slot18, slot19, slot20, slot21, slot4_2, slot7_2
		slot2 = getProxy(ContextProxy)

		if slot7_1 == SYSTEM_DUEL then
			slot0_1.viewComponent:emit(BattleResultMediator.ON_BACK_TO_DUEL_SCENE)

			return
		elseif slot7_1 == SYSTEM_ACT_BOSS then
			slot3, slot4_2 = slot2:getContextByMediator(PreCombatMediator)

			if slot3 then
				slot4_2:removeChild(slot3)
			end

			if slot2:getCurrentContext():getContextByMediator(ContinuousOperationMediator) then
				local slot11_2, slot18_2
				slot0_1:sendNotification(ContinuousOperationMediator.CONTINUE_OPERATION)
				existCall(slot0_1.viewComponent.HideConfirmPanel, slot0_1.viewComponent)

				slot5 = getProxy(ActivityProxy):getActivityById(slot0_1.contextData.actId)
				slot8 = slot5:IsOilLimit(slot0_1.contextData.stageId)
				slot10 = getProxy(FleetProxy):getActivityFleets()[slot0_1.contextData.actId]
				slot11_2 = 0
				slot12 = pg.activity_event_worldboss[slot5:getConfig("config_id")].use_oil_limit[slot0_1.contextData.mainFleetId]

				slot13 = function(slot0, slot1)
					local slot2
					slot2 = slot0:GetCostSum().oil

					if slot1 > 0 then
						slot2 = math.min(slot2, slot1)
					end

					slot11_2 = slot11_2 + slot2
				end

				slot13(slot10[slot0_1.contextData.mainFleetId], slot8 and slot12[1] or 0)
				slot13(slot10[slot0_1.contextData.mainFleetId + 10], slot8 and slot12[2] or 0)

				if getProxy(PlayerProxy):getRawData().oil < slot11_2 then
					slot0_1:DisplayTotalReward(i18n("multiple_sorties_stop_reason1"))

					return
				end

				if getProxy(PlayerProxy):getRawData():getMaxShipBag() <= getProxy(BayProxy):getShipCount() then
					slot0_1:DisplayTotalReward(i18n("multiple_sorties_stop_reason3"))

					return
				end

				slot17 = _.map(_.values(slot10[slot0_1.contextData.mainFleetId].ships), function (slot0)
					local slot1
					slot1 = getProxy(BayProxy):getShipById(slot0)

					if slot1 and slot1.energy == Ship.ENERGY_LOW then
						return slot1
					end
				end)

				if #slot17 > 0 then
					slot21 = slot0_1

					slot21:DisplayTotalReward(i18n("multiple_sorties_stop_reason2", Fleet.DEFAULT_NAME_BOSS_ACT[slot0_1.contextData.mainFleetId], table.concat(_.map(slot17, function (slot0)
						return "「" .. slot0:getConfig("name") .. "」"
					end), "")))

					return
				end

				if slot0_1.contextData.statistics._battleScore <= ys.Battle.BattleConst.BattleScore.C then
					slot0_1:DisplayTotalReward(i18n("multiple_sorties_stop_reason4"))

					return
				end

				slot18_2 = pg.GuildMsgBoxMgr.GetInstance()

				if slot18_2:GetShouldShowBattleTip() then
					slot19 = getProxy(GuildProxy)
					slot20 = slot19
					slot19 = slot19.getRawData(slot20)
					slot20 = slot19 and slot19:getWeeklyTask()

					if slot20 and slot20.id ~= 0 then
						slot18_2:SubmitTask(function (slot0, slot1)
							if slot1 then
								slot18_2:CancelShouldShowBattleTip()
							end
						end)
					end
				end

				slot19 = slot2:getCurrentContext():getContextByMediator(ContinuousOperationMediator)

				if slot19 and not slot19.data.autoFlag then
					slot0_1:DisplayTotalReward()

					return
				end

				if slot0_1.contextData.continuousBattleTimes < 1 then
					slot0_1:DisplayTotalReward()

					return
				end

				slot0_1:sendNotification(BattleResultMediator.ON_COMPLETE_BATTLE_RESULT)

				return
			end
		elseif slot7_1 == SYSTEM_ROUTINE or slot7_1 == SYSTEM_SUB_ROUTINE then
			slot3 = slot2:getContextByMediator(DailyLevelMediator)

			if slot3 then
				slot3:removeChild(slot3:getContextByMediator(PreCombatMediator))
			end
		elseif slot7_1 == SYSTEM_SCENARIO then
			slot3 = slot2:getContextByMediator(LevelMediator2)
			slot4_2 = slot3:getContextByMediator(ChapterPreCombatMediator)

			if slot4_2 then
				slot3:removeChild(slot4_2)
			end

			if slot0_1.contextData.score > 1 then
				slot0_1:showExtraChapterActSocre()
			end

			slot5 = getProxy(ChapterProxy)
			slot6 = slot5:getActiveChapter()

			if slot6 then
				if slot6:existOni() then
					slot6:clearSubmarineFleet()
					slot5:updateChapter(slot6)
				elseif slot6:isPlayingWithBombEnemy() then
					slot6.fleets = {
						slot6.fleet
					}
					slot6.findex = 1

					slot5:updateChapter(slot6)
				end
			end
		elseif slot7_1 == SYSTEM_CHALLENGE then
			slot3 = getProxy(ChallengeProxy)
			slot4_2 = slot0_1.contextData.mode
			slot5 = slot3:getUserChallengeInfo(slot4_2)

			if slot0_1.contextData.score < ys.Battle.BattleConst.BattleScore.S then
				slot0_1:sendNotification(GAME.CHALLENGE2_RESET, {
					mode = slot4_2
				})
			else
				slot6 = slot5:IsFinish()

				slot5:updateLevelForward()

				if slot5:getMode() == ChallengeProxy.MODE_INFINITE and slot6 then
					slot5:setInfiniteDungeonIDListByLevel()
				end
			end

			slot6 = slot3:getChallengeInfo()

			if not slot3:userSeaonExpire(slot5:getMode()) then
				slot6:checkRecord(slot5)
			end

			if not slot1.goToNext then
				slot7_2 = slot2:getContextByMediator(ChallengeMainMediator)

				if slot7_2 then
					slot7_2:removeChild(slot7_2:getContextByMediator(ChallengePreCombatMediator))
				end
			end
		elseif slot7_1 == SYSTEM_HP_SHARE_ACT_BOSS then
			slot3, slot4_2 = slot2:getContextByMediator(PreCombatMediator)

			if slot3 then
				slot4_2:removeChild(slot3)
			end
		elseif slot7_1 == SYSTEM_WORLD_BOSS then
			slot3 = slot2:getContextByMediator(WorldBossMediator)
			slot4_2 = slot3:getContextByMediator(WorldBossFormationMediator)

			if slot4_2 then
				slot3:removeChild(slot4_2)
			end
		elseif slot7_1 == SYSTEM_WORLD then
			slot3 = slot2:getContextByMediator(WorldMediator)
			slot4_2 = slot3:getContextByMediator(WorldPreCombatMediator)
			slot4_2 = slot4_2 or slot3:getContextByMediator(WorldBossInformationMediator)

			if slot4_2 then
				slot3:removeChild(slot4_2)
			end
		elseif slot7_1 == SYSTEM_BOSS_RUSH or slot7_1 == SYSTEM_BOSS_RUSH_EX or slot7_1 == SYSTEM_BOSS_RUSH_COLLABRATE then
			local slot8_2
			slot3 = ys.Battle.BattleConst.BattleScore.C < slot0_1.contextData.score
			slot4_2 = slot0_1.contextData.actId
			slot6 = getProxy(ActivityProxy):getActivityById(slot4_2):GetSeriesData()

			assert(slot6)

			slot7_2 = slot6:GetStaegLevel() + 1
			slot8_2 = slot6:GetExpeditionIds()
			slot9 = slot2:getCurrentContext():getContextByMediator(ContinuousOperationMediator)
			slot10 = not slot9 or slot9.data.autoFlag
			slot0_1.contextData.isAutoFight = slot10

			if slot2:getCurrentContext():getContextByMediator(ContinuousOperationMediator) then
				local slot11_2_1
				slot11_2_1 = pg.GuildMsgBoxMgr.GetInstance()

				if slot11_2_1:GetShouldShowBattleTip() then
					slot12 = getProxy(GuildProxy)
					slot13 = slot12
					slot12 = slot12.getRawData(slot13)
					slot13 = slot12 and slot12:getWeeklyTask()

					if slot13 and slot13.id ~= 0 then
						slot11_2_1:SubmitTask(function (slot0, slot1)
							if slot1 then
								slot11_2_1:CancelShouldShowBattleTip()
							end
						end)
					end
				end
			end

			if not slot3 or slot7_2 > #slot8_2 or not slot10 then
				slot11 = slot2:GetPrevContext(1)
				slot12 = slot11:getContextByMediator(BossRushPreCombatMediator)

				if slot12 then
					slot11:removeChild(slot12)
				end

				slot13 = slot11:getContextByMediator(BossRushFleetSelectMediator)

				if slot13 then
					slot11:removeChild(slot13)
				end

				slot0_1:sendNotification(GAME.BOSSRUSH_SETTLE, {
					actId = slot0_1.contextData.actId
				})
			else
				seriesAsync({
					function (slot0)
						slot0_1:addSubLayers(Context.New({
							mediator = ChallengePassedMediator,
							viewComponent = BossRushPassedLayer,
							data = {
								curIndex = slot7_2 - 1,
								maxIndex = #slot8_2
							},
							onRemoved = slot0
						}))
					end,
					function (slot0)
						slot0_1:sendNotification(GAME.BEGIN_STAGE, {
							system = slot0_1.contextData.system,
							actId = slot4_2,
							continuousBattleTimes = slot0_1.contextData.continuousBattleTimes,
							totalBattleTimes = slot0_1.contextData.totalBattleTimes
						})
					end
				})
			end

			return
		elseif slot7_1 == SYSTEM_CARDPUZZLE then
			-- Nothing
		elseif slot7_1 == SYSTEM_BOSS_SINGLE or slot7_1 == SYSTEM_BOSS_SINGLE_VARIABLE then
			slot3, slot4 = slot2:getContextByMediator(PreCombatMediator)

			if slot3 then
				slot4:removeChild(slot3)
			end

			if slot2:getCurrentContext():getContextByMediator(BossSingleContinuousOperationMediator) then
				local slot8_2_1, slot15_2
				slot0_1:sendNotification(BossSingleContinuousOperationMediator.CONTINUE_OPERATION)
				existCall(slot0_1.viewComponent.HideConfirmPanel, slot0_1.viewComponent)

				slot7 = getProxy(FleetProxy):getActivityFleets()[slot0_1.contextData.actId]
				slot8_2_1 = 0
				slot9 = getProxy(ActivityProxy):getActivityById(slot0_1.contextData.actId):GetOilLimits()[slot0_1.contextData.mainFleetId]

				slot10 = function(slot0, slot1)
					local slot2
					slot2 = slot0:GetCostSum().oil

					if slot1 > 0 then
						slot2 = math.min(slot2, slot1)
					end

					slot8_2_1 = slot8_2_1 + slot2
				end

				slot10(slot7[slot0_1.contextData.mainFleetId], slot9[1] or 0)
				slot10(slot7[slot0_1.contextData.mainFleetId + 10], slot9[2] or 0)

				if getProxy(PlayerProxy):getRawData().oil < slot8_2_1 then
					slot0_1:DisplayBossSingleTotalReward(i18n("multiple_sorties_stop_reason1"))

					return
				end

				if getProxy(PlayerProxy):getRawData():getMaxShipBag() <= getProxy(BayProxy):getShipCount() then
					slot0_1:DisplayBossSingleTotalReward(i18n("multiple_sorties_stop_reason3"))

					return
				end

				slot14 = _.map(_.values(slot7[slot0_1.contextData.mainFleetId].ships), function (slot0)
					local slot1
					slot1 = getProxy(BayProxy):getShipById(slot0)

					if slot1 and slot1.energy == Ship.ENERGY_LOW then
						return slot1
					end
				end)

				if #slot14 > 0 then
					slot18 = slot0_1

					slot18:DisplayBossSingleTotalReward(i18n("multiple_sorties_stop_reason2", Fleet.DEFAULT_NAME_BOSS_ACT[slot0_1.contextData.mainFleetId], table.concat(_.map(slot14, function (slot0)
						return "「" .. slot0:getConfig("name") .. "」"
					end), "")))

					return
				end

				if slot0_1.contextData.statistics._battleScore <= ys.Battle.BattleConst.BattleScore.C then
					slot0_1:DisplayBossSingleTotalReward(i18n("multiple_sorties_stop_reason4"))

					return
				end

				slot15_2 = pg.GuildMsgBoxMgr.GetInstance()

				if slot15_2:GetShouldShowBattleTip() then
					slot16 = getProxy(GuildProxy)
					slot17 = slot16
					slot16 = slot16.getRawData(slot17)
					slot17 = slot16 and slot16:getWeeklyTask()

					if slot17 and slot17.id ~= 0 then
						slot15_2:SubmitTask(function (slot0, slot1)
							if slot1 then
								slot15_2:CancelShouldShowBattleTip()
							end
						end)
					end
				end

				slot16 = slot2:getCurrentContext():getContextByMediator(BossSingleContinuousOperationMediator)

				if slot16 and not slot16.data.autoFlag then
					slot0_1:DisplayBossSingleTotalReward()

					return
				end

				if slot0_1.contextData.continuousBattleTimes < 1 then
					slot0_1:DisplayBossSingleTotalReward()

					return
				end

				slot0_1:sendNotification(BattleResultMediator.ON_COMPLETE_BATTLE_RESULT)

				return
			end
		else
			slot3 = slot2:getContextByMediator(LevelMediator2)

			if slot3 then
				slot3:removeChild(slot3:getContextByMediator(PreCombatMediator))
			end
		end

		slot0_1:sendNotification(GAME.GO_BACK)
	end)
	slot0_1:bind(slot0_0.ON_GO_TO_MAIN_SCENE, function (slot0)
		slot0_1:sendNotification(GAME.CHANGE_SCENE, SCENE.MAINUI)
	end)
	slot0_1:bind(slot0_0.ON_GO_TO_TASK_SCENE, function (slot0)
		local slot2
		slot2 = getProxy(ContextProxy):getContextByMediator(LevelMediator2)

		if slot2 then
			slot2:removeChild(slot2:getContextByMediator(PreCombatMediator))
		end

		slot0_1:sendNotification(GAME.CHANGE_SCENE, SCENE.TASK)
	end)
	slot0_1:bind(slot0_0.ON_BACK_TO_DUEL_SCENE, function (slot0)
		local slot2
		slot2 = getProxy(ContextProxy):getContextByMediator(MilitaryExerciseMediator)

		if slot2 then
			slot2:removeChild(slot2:getContextByMediator(ExercisePreCombatMediator))
		end

		slot0_1:sendNotification(GAME.GO_BACK)
	end)
	slot0_1:bind(slot0_0.GET_NEW_SHIP, function (slot0, slot1, slot2, slot3)
		slot0_1:addSubLayers(Context.New({
			mediator = NewShipMediator,
			viewComponent = NewShipLayer,
			data = {
				ship = slot1,
				autoExitTime = slot3
			},
			onRemoved = slot2
		}))
	end)
	slot0_1:bind(slot0_0.OPEN_FAIL_TIP_LAYER, function (slot0)
		setActive(slot0_1.viewComponent._tf, false)
		slot0_1:addSubLayers(Context.New({
			mediator = BattleFailTipMediator,
			viewComponent = BattleFailTipLayer,
			data = {
				mainShips = slot8_1,
				battleSystem = slot0_1.contextData.system
			},
			onRemoved = function ()
				slot0_1.viewComponent:emit(BattleResultMediator.ON_BACK_TO_DUEL_SCENE)
			end
		}))
	end)
	slot0_1:bind(slot0_0.DIRECT_EXIT, function (slot0, slot1)
		slot0_1:sendNotification(GAME.GO_BACK)
	end)
	slot0_1:bind(slot0_0.REENTER_STAGE, function (slot0)
		slot0_1:sendNotification(GAME.BEGIN_STAGE, {
			stageId = slot0_1.contextData.stageId,
			mainFleetId = slot0_1.contextData.mainFleetId,
			system = slot0_1.contextData.system,
			actId = slot0_1.contextData.actId,
			rivalId = slot0_1.contextData.rivalId,
			variableBuffList = slot0_1.contextData.variableBuffList,
			continuousBattleTimes = slot0_1.contextData.continuousBattleTimes,
			totalBattleTimes = slot0_1.contextData.totalBattleTimes,
			useVariableTicket = slot0_1.contextData.useVariableTicket
		})
	end)
	slot0_1:bind(slot0_0.PRE_BATTLE_FAIL_EXIT, function (slot0)
		if slot7_1 == SYSTEM_SCENARIO then
			getProxy(ChapterProxy):StopAutoFight(ChapterConst.AUTOFIGHT_STOP_REASON.BATTLE_FAILED)
		end
	end)
	slot0_1:bind(GAME.ACT_BOSS_EXCHANGE_TICKET, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ACT_BOSS_EXCHANGE_TICKET, {
			stageId = slot1
		})
	end)

	slot9 = 0

	if slot8_1 then
		for slot13, slot14 in ipairs(slot8_1) do
			slot9 = slot14:getBattleTotalExpend() + slot9
		end
	end

	originalPrint("耗时：", slot0_1.contextData.statistics._totalTime, "秒")
	originalPrint("编队基础油耗：", slot9)

	if slot0_1.contextData.statistics._enemyInfoList then
		for slot13, slot14 in pairs(slot0_1.contextData.statistics._enemyInfoList) do
			originalPrint("目标ID>>", slot14.id, "<< 受到伤害共 >>", slot14.damage, "<< 点")
		end
	end

	slot10 = false

	if slot7_1 == SYSTEM_SCENARIO then
		slot10 = getProxy(ChapterProxy):GetChapterAutoFlag(slot5:getActiveChapter().id) == 1
	elseif slot7_1 == SYSTEM_WORLD then
		slot10 = nowWorld().isAutoFight
	end

	slot11 = SettingsConst.GetConfigSettingsActivate(SettingsConst.VibrateOnAutoBattle)

	if ys.Battle.BattleState.IsAutoBotActive() and slot11 and not slot10 then
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_AUTO_BATTLE)
		LuaHelper.Vibrate()
	end

	slot0_1:sendNotification(slot0_0.ON_ENTER_BATTLE_RESULT)
end

slot0_0.showExtraChapterActSocre = function(slot0)
	local slot1, slot3, slot4, slot5, slot12, slot18
	slot1 = getProxy(ActivityProxy)
	slot2 = slot1:getActivitiesByType(ActivityConst.ACTIVITY_TYPE_EXTRA_CHAPTER_RANK)
	slot3 = getProxy(ChapterProxy)
	slot5 = slot3
	slot4 = slot3.getActiveChapter(slot5)
	slot5 = slot4 and slot3:getMapById(slot4:getConfig("map"))

	for slot9, slot10 in ipairs(slot2) do
		if slot10 and not slot10:isEnd() then
			slot12 = slot0.contextData.stageId

			if slot10:getConfig("config_data")[1] == slot12 and slot5 and slot5:isActExtra() then
				slot15, slot16 = ActivityLevelConst.getExtraChapterSocre(slot12, math.floor(slot0.contextData.statistics._totalTime), ActivityLevelConst.getShipsPower(slot0.contextData.prefabFleet or slot0.contextData.oldMainShips), slot10)
				slot17 = slot16 < slot15 and i18n("extra_chapter_record_updated") or i18n("extra_chapter_record_not_updated")

				if slot16 < slot15 then
					slot10.data1 = slot15

					slot1:updateActivity(slot10)

					slot16 = slot15
				end

				slot18 = pg.MsgboxMgr.GetInstance()

				slot18:ShowMsgBox({
					hideNo = true,
					content = i18n("extra_chapter_socre_tip", slot15, slot16, slot17)
				})
			end
		end
	end
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.BEGIN_STAGE_DONE,
		GAME.ACT_BOSS_EXCHANGE_TICKET_DONE,
		ContinuousOperationMediator.CONTINUE_OPERATION,
		slot0_0.SET_SKIP_FLAG,
		GAME.BOSSRUSH_SETTLE_DONE,
		ContinuousOperationMediator.ON_REENTER,
		BossSingleContinuousOperationMediator.CONTINUE_OPERATION,
		BossSingleContinuousOperationMediator.ON_REENTER
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.BEGIN_STAGE_DONE then
		slot0:sendNotification(GAME.CHANGE_SCENE, SCENE.COMBATLOAD, slot3)
	elseif slot2 == GAME.ACT_BOSS_EXCHANGE_TICKET_DONE then
		existCall(slot0.viewComponent.OnActBossExchangeTicket, slot0.viewComponent)
	elseif slot2 == slot0_0.SET_SKIP_FLAG then
		slot0.viewComponent:SetSkipFlag(slot3)
	elseif slot2 == ContinuousOperationMediator.CONTINUE_OPERATION then
		slot0.contextData.continuousBattleTimes = slot0.contextData.continuousBattleTimes - 1
	elseif slot2 == GAME.BOSSRUSH_SETTLE_DONE then
		slot4 = slot0.contextData.system
		slot5 = slot0.contextData.actId
		slot6 = slot3.seriesData
		slot7 = ys.Battle.BattleConst.BattleScore.C < slot0.contextData.score

		if not slot7 and slot4 == SYSTEM_BOSS_RUSH_EX then
			slot0.viewComponent:emit(BattleResultMediator.OPEN_FAIL_TIP_LAYER)

			return
		end

		slot8, slot9 = nil

		if slot4 == SYSTEM_BOSS_RUSH_COLLABRATE then
			slot8 = BossRushDALBattleResultMediator
			slot9 = BossRushDALBattleResultLayer
		elseif slot4 == SYSTEM_BOSS_RUSH_EX then
			slot8 = BossRushBattleResultMediator
			slot9 = BossRushConst.GetEXBattleResultLayer(slot5)
		else
			slot8 = BossRushBattleResultMediator
			slot9 = BossRushBattleResultLayer
		end

		slot0:addSubLayers(Context.New({
			mediator = slot8,
			viewComponent = slot9,
			data = {
				awards = slot3.awards,
				system = slot0.contextData.system,
				actId = slot5,
				seriesData = slot6,
				win = slot7,
				OnClose = slot3.callback,
				isAutoFight = slot0.contextData.isAutoFight
			}
		}), true)
		slot0.viewComponent:closeView()
	elseif slot2 == ContinuousOperationMediator.ON_REENTER then
		if not slot3.autoFlag then
			slot0:DisplayTotalReward()

			return
		end

		slot4 = getProxy(ActivityProxy):getActivityById(slot0.contextData.actId)
		slot8 = getProxy(PlayerProxy):getRawData():getResource(pg.activity_event_worldboss[slot4:getConfig("config_id")].ticket)

		if slot4:GetStageBonus(slot0.contextData.stageId) == 0 and getProxy(SettingsProxy):isTipActBossExchangeTicket() == 1 and slot8 > 0 then
			slot0:sendNotification(GAME.ACT_BOSS_EXCHANGE_TICKET, {
				stageId = slot0.contextData.stageId
			})

			return
		end

		slot0.viewComponent:emit(slot0_0.REENTER_STAGE)
	elseif slot2 == BossSingleContinuousOperationMediator.CONTINUE_OPERATION then
		slot0.contextData.continuousBattleTimes = slot0.contextData.continuousBattleTimes - 1
	elseif slot2 == BossSingleContinuousOperationMediator.ON_REENTER then
		if not slot3.autoFlag then
			slot0:DisplayBossSingleTotalReward()

			return
		end

		slot0.viewComponent:emit(slot0_0.REENTER_STAGE)
	end
end

slot0_0.DisplayTotalReward = function(slot0_1, slot1)
	local slot2, slot4
	slot2 = getProxy(ContextProxy):getCurrentContext():getContextByMediator(ContinuousOperationMediator)
	slot4 = getProxy(ChapterProxy):PopActBossRewards()

	LoadContextCommand.LoadLayerOnTopContext(Context.New({
		mediator = ActivityBossTotalRewardPanelMediator,
		viewComponent = ActivityBossTotalRewardPanel,
		data = {
			onClose = function ()
				slot0_1.viewComponent:emit(BaseUI.ON_BACK)
			end,
			stopReason = slot1,
			rewards = slot4,
			isAutoFight = slot2 and slot2.data.autoFlag or nil,
			continuousBattleTimes = slot0_1.contextData.continuousBattleTimes,
			totalBattleTimes = slot0_1.contextData.totalBattleTimes
		}
	}))
end

slot0_0.DisplayBossSingleTotalReward = function(slot0_1, slot1)
	local slot2, slot4
	slot2 = getProxy(ContextProxy):getCurrentContext():getContextByMediator(BossSingleContinuousOperationMediator)
	slot4 = getProxy(ChapterProxy):PopBossSingleRewards()

	LoadContextCommand.LoadLayerOnTopContext(Context.New({
		mediator = BossSingleTotalRewardPanelMediator,
		viewComponent = BossSingleTotalRewardPanel,
		data = {
			onConfirm = function ()
				slot0_1.viewComponent:emit(BaseUI.ON_BACK)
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

				slot0_1.viewComponent:emit(BaseUI.ON_BACK)
			end,
			stopReason = slot1,
			rewards = slot4,
			isAutoFight = slot2 and slot2.data.autoFlag or nil,
			continuousBattleTimes = slot0_1.contextData.continuousBattleTimes,
			totalBattleTimes = slot0_1.contextData.totalBattleTimes
		}
	}))
end

slot0_0.GetResultView = function(slot0)
	slot0_0.RESULT_VIEW_TRANSFORM = slot0_0.RESULT_VIEW_TRANSFORM or {
		[SYSTEM_CHALLENGE] = BattleChallengeResultLayer,
		[SYSTEM_DODGEM] = BattleDodgemResultLayer,
		[SYSTEM_SUBMARINE_RUN] = BattleSubmarineRunResultLayer,
		[SYSTEM_SUB_ROUTINE] = BattleSubmarineRoutineResultLayer,
		[SYSTEM_HP_SHARE_ACT_BOSS] = BattleContributionResultLayer,
		[SYSTEM_BOSS_EXPERIMENT] = BattleExperimentResultLayer,
		[SYSTEM_ACT_BOSS] = BattleActivityBossResultLayer,
		[SYSTEM_WORLD_BOSS] = BattleWorldBossResultLayer,
		[SYSTEM_REWARD_PERFORM] = BattleRewardPerformResultLayer,
		[SYSTEM_AIRFIGHT] = BattleAirFightResultLayer,
		[SYSTEM_GUILD] = BattleGuildBossResultLayer,
		[SYSTEM_CARDPUZZLE] = BattleAirFightResultLayer
	}

	return slot0_0.RESULT_VIEW_TRANSFORM[slot0] or BattleResultLayer
end

return slot0_0

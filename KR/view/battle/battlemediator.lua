local slot0_0, slot1_0, slot2_0
slot0_0 = class("BattleMediator", import("..base.ContextMediator"))
slot0_0.ON_BATTLE_RESULT = "BattleMediator:ON_BATTLE_RESULT"
slot0_0.ON_PAUSE = "BattleMediator:ON_PAUSE"
slot0_0.ENTER = "BattleMediator:ENTER"
slot0_0.ON_BACK_PRE_SCENE = "BattleMediator:ON_BACK_PRE_SCENE"
slot0_0.ON_LEAVE = "BattleMediator:ON_LEAVE"
slot0_0.ON_QUIT_BATTLE_MANUALLY = "BattleMediator:ON_QUIT_BATTLE_MANUALLY"
slot0_0.HIDE_ALL_BUTTONS = "BattleMediator:HIDE_ALL_BUTTONS"
slot0_0.ON_CHAT = "BattleMediator:ON_CHAT"
slot0_0.CLOSE_CHAT = "BattleMediator:CLOSE_CHAT"
slot0_0.ON_AUTO = "BattleMediator:ON_AUTO"
slot0_0.UPDATE_AUTO_COUNT = "BattleMediator:UPDATE_AUTO_COUNT"
slot0_0.ON_PUZZLE_RELIC = "BattleMediator.ON_PUZZLE_RELIC"
slot0_0.ON_PUZZLE_CARD = "BattleMediator.ON_PUZZLE_CARD"

slot0_0.register = function(slot0_1)
	local slot3, slot1_1, slot2_1
	slot1_1 = pg.BrightnessMgr.GetInstance()

	slot1_1:SetScreenNeverSleep(true)
	slot0_1:GenBattleData()

	slot0_1.contextData.battleData = slot0_1._battleData
	slot1_1 = ys.Battle.BattleState.GetInstance()
	slot2_1 = slot0_1.contextData.system

	slot0_1:bind(slot0_0.ON_BATTLE_RESULT, function (slot0, slot1)
		slot0_1:sendNotification(GAME.FINISH_STAGE, {
			token = slot0_1.contextData.token,
			mainFleetId = slot0_1.contextData.mainFleetId,
			stageId = slot0_1.contextData.stageId,
			rivalId = slot0_1.contextData.rivalId,
			memory = slot0_1.contextData.memory,
			bossId = slot0_1.contextData.bossId,
			exitCallback = slot0_1.contextData.exitCallback,
			system = slot2_1,
			statistics = slot1,
			actId = slot0_1.contextData.actId,
			mode = slot0_1.contextData.mode,
			puzzleCombatID = slot0_1.contextData.puzzleCombatID,
			useVariableTicket = slot0_1.contextData.useVariableTicket,
			isSimulate = slot0_1.contextData.isSimulate
		})
	end)
	slot0_1:bind(slot0_0.ON_AUTO, function (slot0, slot1)
		slot0_1:onAutoBtn(slot1)
	end)
	slot0_1:bind(slot0_0.ON_PAUSE, function (slot0)
		slot0_1:onPauseBtn()
	end)
	slot0_1:bind(slot0_0.ON_LEAVE, function (slot0)
		slot0_1:warnFunc()
	end)
	slot0_1:bind(slot0_0.ON_CHAT, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = NotificationMediator,
			viewComponent = NotificationLayer,
			data = {
				form = NotificationLayer.FORM_BATTLE
			}
		}))
	end)
	slot0_1:bind(slot0_0.ENTER, function (slot0)
		slot1_1:EnterBattle(slot0_1._battleData, slot0_1.contextData.prePause)
	end)
	slot0_1:bind(slot0_0.ON_BACK_PRE_SCENE, function ()
		local slot0, slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9
		slot0 = getProxy(ContextProxy)
		slot1 = slot0:getContextByMediator(DailyLevelMediator)
		slot2 = slot0:getContextByMediator(LevelMediator2)
		slot3 = slot0:getContextByMediator(ChallengeMainMediator)
		slot4 = slot0:getContextByMediator(ActivityBossMediatorTemplate)
		slot5 = slot0:getContextByMediator(WorldMediator)
		slot6 = slot0:getContextByMediator(WorldBossMediator)
		slot7, slot8 = slot0:getContextByMediator(BossSinglePreCombatMediator)

		if slot6 and slot0_1.contextData.bossId then
			slot0_1:sendNotification(GAME.WORLD_BOSS_BATTLE_QUIT, {
				id = slot0_1.contextData.bossId
			})

			slot9 = slot6:getContextByMediator(WorldBossFormationMediator)

			if slot9 then
				slot6:removeChild(slot9)
			end
		elseif slot5 then
			slot9 = slot5:getContextByMediator(WorldPreCombatMediator)
			slot9 = slot9 or slot5:getContextByMediator(WorldBossInformationMediator)

			if slot9 then
				slot5:removeChild(slot9)
			end
		elseif slot1 then
			slot1:removeChild(slot1:getContextByMediator(PreCombatMediator))
		elseif slot3 then
			slot0_1:sendNotification(GAME.CHALLENGE2_RESET, {
				mode = slot0_1.contextData.mode
			})
			slot3:removeChild(slot3:getContextByMediator(ChallengePreCombatMediator))
		elseif slot2 then
			if slot2_1 == SYSTEM_DUEL then
				-- Nothing
			elseif slot2_1 == SYSTEM_SCENARIO then
				slot9 = slot2:getContextByMediator(ChapterPreCombatMediator)

				if slot9 then
					slot2:removeChild(slot9)
				end
			elseif slot2_1 ~= SYSTEM_PERFORM and slot2_1 ~= SYSTEM_SIMULATION then
				slot9 = slot2:getContextByMediator(PreCombatMediator)

				if slot9 then
					slot2:removeChild(slot9)
				end
			end
		elseif slot4 then
			slot9 = slot4:getContextByMediator(PreCombatMediator)

			if slot9 then
				slot4:removeChild(slot9)
			end
		elseif slot7 then
			slot9 = slot8:removeChild(slot7)
		end

		slot0_1:sendNotification(GAME.GO_BACK)
	end)
	slot0_1:bind(slot0_0.ON_QUIT_BATTLE_MANUALLY, function (slot0)
		local slot1, slot2
		if slot2_1 == SYSTEM_SCENARIO then
			getProxy(ChapterProxy):StopAutoFight(ChapterConst.AUTOFIGHT_STOP_REASON.MANUAL)
		elseif slot2_1 == SYSTEM_WORLD then
			nowWorld():TriggerAutoFight(false)
		elseif slot2_1 == SYSTEM_ACT_BOSS then
			if getProxy(ContextProxy):getCurrentContext():getContextByMediator(ContinuousOperationMediator) then
				slot1 = getProxy(ContextProxy):GetPrevContext(1)

				slot1:addChild(Context.New({
					mediator = ActivityBossTotalRewardPanelMediator,
					viewComponent = ActivityBossTotalRewardPanel,
					data = {
						isLayer = true,
						isAutoFight = false,
						rewards = getProxy(ChapterProxy):PopActBossRewards(),
						continuousBattleTimes = slot0_1.contextData.continuousBattleTimes,
						totalBattleTimes = slot0_1.contextData.totalBattleTimes
					}
				}))
			end
		elseif slot2_1 == SYSTEM_BOSS_RUSH or slot2_1 == SYSTEM_BOSS_RUSH_COLLABRATE then
			if getProxy(ContextProxy):getCurrentContext():getContextByMediator(ContinuousOperationMediator) then
				slot1 = getProxy(ActivityProxy):PopBossRushAwards()
				slot2 = getProxy(ContextProxy):GetPrevContext(1)

				slot2:addChild(Context.New({
					mediator = BossRushTotalRewardPanelMediator,
					viewComponent = BossRushTotalRewardPanel,
					data = {
						isAutoFight = false,
						isLayer = true,
						rewards = slot1
					}
				}))
			end
		elseif (slot2_1 == SYSTEM_BOSS_SINGLE or slot2_1 == SYSTEM_BOSS_SINGLE_VARIABLE) and getProxy(ContextProxy):getCurrentContext():getContextByMediator(BossSingleContinuousOperationMediator) then
			slot1 = getProxy(ContextProxy):GetPrevContext(1)

			slot1:addChild(Context.New({
				mediator = BossSingleTotalRewardPanelMediator,
				viewComponent = BossSingleTotalRewardPanel,
				data = {
					isLayer = true,
					isAutoFight = false,
					rewards = getProxy(ChapterProxy):PopBossSingleRewards(),
					continuousBattleTimes = slot0_1.contextData.continuousBattleTimes,
					totalBattleTimes = slot0_1.contextData.totalBattleTimes
				}
			}))
		end
	end)
	slot0_1:bind(slot0_0.ON_PUZZLE_RELIC, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = CardPuzzleRelicDeckMediator,
			viewComponent = CardPuzzleRelicDeckLayerCombat,
			data = slot1
		}))
		slot1_1:Pause()
	end)
	slot0_1:bind(slot0_0.ON_PUZZLE_CARD, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = CardPuzzleCardDeckMediator,
			viewComponent = CardPuzzleCardDeckLayerCombat,
			data = slot1
		}))
		slot1_1:Pause()
	end)

	if slot0_1.contextData.continuousBattleTimes and slot0_1.contextData.continuousBattleTimes > 0 then
		if slot2_1 == SYSTEM_BOSS_SINGLE or slot2_1 == SYSTEM_BOSS_SINGLE_VARIABLE then
			if not getProxy(ContextProxy):getCurrentContext():getContextByMediator(BossSingleContinuousOperationMediator) then
				slot3 = CreateShell(slot0_1.contextData)

				slot0_1:addSubLayers(Context.New({
					mediator = BossSingleContinuousOperationMediator,
					viewComponent = BossSingleContinuousOperationPanel,
					data = slot3
				}))
			end
		elseif not getProxy(ContextProxy):getCurrentContext():getContextByMediator(ContinuousOperationMediator) then
			slot3 = CreateShell(slot0_1.contextData)

			slot0_1:addSubLayers(Context.New({
				mediator = ContinuousOperationMediator,
				viewComponent = ContinuousOperationPanel,
				data = slot3
			}))
		end

		slot0_1.contextData.battleData.hideAllButtons = true
	end

	slot3 = getProxy(PlayerProxy)

	if slot3 then
		slot0_1.player = slot3:getData()

		slot3:setFlag("battle", true)
		slot3:setFlag("random_skin", true)
	end
end

slot0_0.onAutoBtn = function(slot0, slot1)
	slot0:sendNotification(GAME.AUTO_BOT, {
		isActiveBot = slot1.isOn,
		toggle = slot1.toggle,
		system = slot1.system
	})
end

slot0_0.updateAutoCount = function(slot0, slot1)
	slot3 = ys.Battle.BattleState.GetInstance():GetProxyByName(ys.Battle.BattleDataProxy.__name):AutoStatistics(slot1.isOn)
end

slot0_0.onPauseBtn = function(slot0_1)
	local slot2, slot3, slot1_1
	slot1_1 = ys.Battle.BattleState.GetInstance()

	if slot0_1.contextData.system == SYSTEM_PROLOGUE or slot0_1.contextData.system == SYSTEM_PERFORM then
		slot2 = {}

		if EPILOGUE_SKIPPABLE then
			table.insert(slot2, 1, {
				text = "关爱胡德",
				btnType = pg.MsgboxMgr.BUTTON_RED,
				onCallback = function ()
					slot1_1:Deactive()
					slot0_1:sendNotification(GAME.CHANGE_SCENE, SCENE.CREATE_PLAYER)
				end
			})
		end

		slot3 = pg.MsgboxMgr.GetInstance()

		slot3:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("help_battle_rule"),
			onClose = function ()
				ys.Battle.BattleState.GetInstance():Resume()
			end,
			onNo = function ()
				ys.Battle.BattleState.GetInstance():Resume()
			end,
			custom = slot2
		})
		slot1_1:Pause()
	elseif slot0_1.contextData.system == SYSTEM_DODGEM then
		slot3 = pg.MsgboxMgr.GetInstance()

		slot3:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("help_battle_warspite"),
			onClose = function ()
				ys.Battle.BattleState.GetInstance():Resume()
			end,
			onNo = function ()
				ys.Battle.BattleState.GetInstance():Resume()
			end,
			custom = {
				{
					text = "text_cancel_fight",
					btnType = pg.MsgboxMgr.BUTTON_RED,
					onCallback = function ()
						slot0_1:warnFunc(function ()
							ys.Battle.BattleState.GetInstance():Resume()
						end)
					end
				}
			}
		})
		slot1_1:Pause()
	elseif slot0_1.contextData.system == SYSTEM_SIMULATION then
		slot3 = pg.MsgboxMgr.GetInstance()

		slot3:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("help_battle_rule"),
			onClose = function ()
				ys.Battle.BattleState.GetInstance():Resume()
			end,
			onNo = function ()
				ys.Battle.BattleState.GetInstance():Resume()
			end,
			custom = {
				{
					text = "text_cancel_fight",
					btnType = pg.MsgboxMgr.BUTTON_RED,
					onCallback = function ()
						slot0_1:warnFunc(function ()
							ys.Battle.BattleState.GetInstance():Resume()
						end)
					end
				}
			}
		})
		slot1_1:Pause()
	elseif slot0_1.contextData.system == SYSTEM_SUBMARINE_RUN or slot0_1.contextData.system == SYSTEM_SUB_ROUTINE or slot0_1.contextData.system == SYSTEM_REWARD_PERFORM or slot0_1.contextData.system == SYSTEM_AIRFIGHT then
		slot1_1:Pause()
		slot0_1:warnFunc(function ()
			ys.Battle.BattleState.GetInstance():Resume()
		end)
	elseif slot0_1.contextData.system == SYSTEM_CARDPUZZLE then
		slot0_1:addSubLayers(Context.New({
			mediator = CardPuzzleCombatPauseMediator,
			viewComponent = CardPuzzleCombatPauseLayer
		}))
		slot1_1:Pause()
	else
		slot0_1.viewComponent:updatePauseWindow()
		slot1_1:Pause()
	end
end

slot0_0.warnFunc = function(slot0_1, slot1_1)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot2_1
	slot2_1 = ys.Battle.BattleState.GetInstance()
	slot3 = slot0_1.contextData.system
	slot4, slot5 = nil

	slot6 = function()
		slot2_1:Stop()
	end

	slot7 = slot0_1.contextData.warnMsg

	if slot7 and #slot7 > 0 then
		slot5 = i18n(slot7)
	elseif slot3 == SYSTEM_CHALLENGE then
		slot5 = i18n("battle_battleMediator_clear_warning")
	elseif slot3 == SYSTEM_SIMULATION then
		slot5 = i18n("tech_simulate_quit")
	elseif slot3 == SYSTEM_SCENARIO_SUB_STRIKE then
		slot5 = i18n("battle_battleMediator_quest_exist_submarine_support")

		slot6 = function()
			slot2_1:GetCommandByName(ys.Battle.BattleScenarioSubStrikeCommand.__name):CalcBattleEnd()
			slot0_1.viewComponent:ClosePauseWindow()
		end
	else
		slot5 = i18n("battle_battleMediator_quest_exist")
	end

	slot8 = function()
		local slot0
		if slot1_1 then
			slot1_1()
		end

		slot0 = slot0_1.viewComponent.leaveBtn:GetComponent(typeof(Animation))

		if slot0 then
			slot0:Play("msgbox_btn_into")
		end
	end

	slot9 = pg.MsgboxMgr.GetInstance()

	slot9:ShowMsgBox({
		modal = true,
		hideYes = true,
		hideNo = true,
		content = slot5,
		onClose = slot8,
		custom = {
			{
				text = "text_cancel",
				onCallback = slot8,
				sound = SFX_CANCEL
			},
			{
				text = "text_exit",
				btnType = pg.MsgboxMgr.BUTTON_RED,
				onCallback = slot6,
				sound = SFX_CONFIRM
			}
		}
	})
end

slot0_0.guideDispatch = function(slot0)
end

slot1_0 = function(slot0_1, slot1_1, slot2, slot3)
	local slot4, slot6, slot11, slot12, slot13, slot14, slot16, slot19, slot5_1, slot9_1
	slot4 = {}

	for slot8, slot9_1 in ipairs(slot1_1:getActiveEquipments()) do
		if slot9_1 then
			slot4[#slot4 + 1] = {
				id = slot9_1.configId,
				skin = slot9_1.skinId,
				equipmentInfo = slot9_1
			}
		else
			slot4[#slot4 + 1] = {
				skin = 0,
				id = slot9_1,
				equipmentInfo = slot9_1
			}
		end
	end

	slot5_1 = {}

	slot6 = function(slot0)
		return {
			level = slot0.level,
			id = ys.Battle.BattleDataFunction.SkillTranform(slot0_1, slot1_1:RemapSkillId(slot0.id, true))
		}
	end

	for slot11, slot12 in pairs(ys.Battle.BattleDataFunction.GenerateHiddenBuff(slot1_1.configId)) do
		slot13 = slot6(slot12)
		slot5_1[slot13.id] = slot13
	end

	for slot11, slot12 in pairs(slot1_1.skills) do
		if not slot12 or slot12.id ~= 14900 or slot1_1.transforms[16412] then
			slot13 = slot6(slot12)
			slot5_1[slot13.id] = slot13
		end
	end

	for slot12, slot13 in ipairs(ys.Battle.BattleDataFunction.GetEquipSkill(slot4)) do
		slot14 = {
			level = slot13.buffLV,
			id = ys.Battle.BattleDataFunction.SkillTranform(slot0_1, slot13.buffID)
		}
		slot5_1[slot14.id] = slot14
	end

	slot9_1 = nil

	(function ()
		local slot0, slot1
		slot9_1 = slot1_1:GetSpWeapon()

		if not slot9_1 then
			return
		end

		slot0 = slot9_1:GetEffect()

		if slot0 == 0 then
			return
		end

		slot1 = {
			level = 1,
			id = ys.Battle.BattleDataFunction.SkillTranform(slot0_1, slot0)
		}
		slot5_1[slot1.id] = slot1
	end)()

	for slot14, slot15 in pairs(slot1_1:getTriggerSkills()) do
		slot16 = {
			level = slot15.level,
			id = ys.Battle.BattleDataFunction.SkillTranform(slot0_1, slot15.id)
		}
		slot5_1[slot16.id] = slot16
	end

	slot11 = slot0_1 == SYSTEM_WORLD
	slot12 = false

	if slot11 then
		slot13 = WorldConst.FetchWorldShip(slot1_1.id)

		if slot13 then
			slot12 = slot13:IsBroken()
		end
	end

	if slot12 then
		for slot16, slot17 in pairs(slot5_1) do
			slot19 = pg.skill_data_template[slot16].world_death_mark[1]

			if slot19 == ys.Battle.BattleConst.DEATH_MARK_SKILL.DEACTIVE then
				slot5_1[slot16] = nil
			elseif slot19 == ys.Battle.BattleConst.DEATH_MARK_SKILL.IGNORE then
				-- Nothing
			end
		end
	end

	return {
		id = slot1_1.id,
		tmpID = slot1_1.configId,
		skinId = slot1_1.skinId,
		level = slot1_1.level,
		equipment = slot4,
		properties = slot1_1:getProperties(slot2, slot3, slot11),
		baseProperties = slot1_1:getShipProperties(),
		proficiency = slot1_1:getEquipProficiencyList(),
		rarity = slot1_1:getRarity(),
		intimacy = slot1_1:getCVIntimacy(),
		shipGS = slot1_1:getShipCombatPower(),
		skills = slot5_1,
		baseList = slot1_1:getBaseList(),
		preloasList = slot1_1:getPreLoadCount(),
		name = slot1_1:getName(),
		deathMark = slot12,
		spWeapon = slot9_1
	}
end

slot2_0 = function(slot0, slot1)
	slot2 = slot0:getProperties(slot1)
	slot3 = slot0:getConfig("id")

	return {
		shipGS = 100,
		intimacy = 100,
		rarity = 1,
		deathMark = false,
		id = slot3,
		tmpID = slot3,
		skinId = slot0:getConfig("skin_id"),
		level = slot0:getConfig("level"),
		equipment = slot0:getConfig("default_equip"),
		properties = slot2,
		baseProperties = slot2,
		proficiency = {
			1,
			1,
			1
		},
		skills = {},
		baseList = {
			1,
			1,
			1
		},
		preloasList = {
			0,
			0,
			0
		},
		name = slot3,
		fleetIndex = slot0:getConfig("location")
	}
end

slot0_0.GenBattleData = function(slot0_1)
	local slot1, slot3, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot16, slot17, slot18, slot19, slot20, slot21, slot22, slot23, slot24, slot25, slot26, slot27, slot28, slot29, slot30, slot31, slot2_1, slot4_1, slot5_1, slot26_1, slot6_1
	slot1 = {}
	slot2_1 = slot0_1.contextData.system
	slot0_1._battleData = slot1
	slot1.battleType = slot0_1.contextData.system
	slot1.StageTmpId = slot0_1.contextData.stageId
	slot1.CMDArgs = slot0_1.contextData.cmdArgs
	slot1.isMemory = slot0_1.contextData.memory
	slot1.MainUnitList = {}
	slot1.VanguardUnitList = {}
	slot1.SubUnitList = {}
	slot1.AidUnitList = {}
	slot1.SupportUnitList = {}
	slot1.SubFlag = -1
	slot1.ActID = slot0_1.contextData.actId
	slot1.bossLevel = slot0_1.contextData.bossLevel
	slot1.bossConfigId = slot0_1.contextData.bossConfigId

	if pg.battle_cost_template[slot2_1].global_buff_effected > 0 then
		slot1.GlobalBuffIDs = underscore.filter(BuffHelper.GetBattleBuffs(slot2_1), function (slot0_2)
			local slot2, slot1_2
			slot1_2 = nil
			slot2 = {
				"dungeon"
			}

			if slot2_1 == SYSTEM_SCENARIO then
				table.insert(slot2, "chapter")

				slot1_2 = getProxy(ChapterProxy):getActiveChapter().id
			end

			return underscore.all(slot2, function (slot0)
				return switch(slot0, {
					chapter = function ()
						return slot0_2:checkChaper(slot1_2)
					end,
					dungeon = function ()
						return slot0_2:checkDungeon(slot0_1.contextData.stageId)
					end
				}, function ()
					return false
				end)
			end)
		end)
	end

	slot3 = pg.battle_cost_template[slot2_1]
	slot4_1 = getProxy(BayProxy)
	slot5_1 = {}

	if slot2_1 == SYSTEM_SCENARIO then
		slot6 = getProxy(ChapterProxy)
		slot7 = slot6:getActiveChapter()
		slot1.RepressInfo = slot7:getRepressInfo()

		slot0_1.viewComponent:setChapter(slot7)

		slot8 = slot7.fleet
		slot1.KizunaJamming = slot7:getExtraFlags()
		slot1.DefeatCount = slot8:getDefeatCount()
		slot1.ChapterBuffIDs, slot1.CommanderList = slot7:getFleetBattleBuffs(slot8)
		slot1.StageWaveFlags = slot7:GetStageFlags()
		slot1.ChapterWeatherIDS = slot7:GetWeather(slot8.line.row, slot8.line.column)
		slot1.MapAuraSkills = slot6.GetChapterAuraBuffs(slot7)
		slot1.MapAidSkills = {}
		slot1.ChapterType = slot7:getPlayType()

		for slot13, slot14 in pairs(slot6.GetChapterAidBuffs(slot7)) do
			table.insert(slot1.AidUnitList, slot1_0(slot2_1, slot13, _.values(slot7:getFleetByShipVO(slot13):getCommanders())))

			for slot21, slot22 in ipairs(slot14) do
				table.insert(slot1.MapAidSkills, slot22)
			end
		end

		slot10 = slot8:getShipsByTeam(TeamType.Main, false)
		slot11 = slot8:getShipsByTeam(TeamType.Vanguard, false)
		slot12 = {}
		slot13 = _.values(slot8:getCommanders())
		slot14 = {}
		slot15, slot16 = slot6.getSubAidFlag(slot7, slot0_1.contextData.stageId)

		if slot15 == true or slot15 > 0 then
			slot1.SubFlag = 1
			slot1.TotalSubAmmo = 1
			slot12 = slot16:getShipsByTeam(TeamType.Submarine, false)
			slot14 = _.values(slot16:getCommanders())
			slot17, slot1.SubCommanderList = slot7:getFleetBattleBuffs(slot16)
		else
			slot1.SubFlag = slot15

			if slot15 ~= ys.Battle.BattleConst.SubAidFlag.AID_EMPTY then
				slot1.TotalSubAmmo = 0
			end
		end

		slot0_1.mainShips = {}

		slot17 = function(slot0, slot1, slot2)
			local slot3, slot4, slot5
			slot3 = slot0.id
			slot4 = slot0.hpRant * 0.0001

			if table.contains(slot5_1, slot3) then
				BattleVertify.cloneShipVertiry = true
			end

			slot5_1[#slot5_1 + 1] = slot3
			slot5 = slot1_0(slot2_1, slot0, slot1)
			slot5.initHPRate = slot4

			table.insert(slot0_1.mainShips, slot0)
			table.insert(slot2, slot5)
		end

		for slot21, slot22 in ipairs(slot10) do
			slot17(slot22, slot13, slot1.MainUnitList)
		end

		for slot21, slot22 in ipairs(slot11) do
			slot17(slot22, slot13, slot1.VanguardUnitList)
		end

		for slot21, slot22 in ipairs(slot12) do
			slot17(slot22, slot14, slot1.SubUnitList)
		end

		slot18 = slot7:getChapterSupportFleet()

		if slot18 then
			for slot23, slot24 in pairs(slot18:getShips()) do
				slot17(slot24, {}, slot1.SupportUnitList)
			end
		end

		slot0_1.viewComponent:setFleet(slot10, slot11, slot12)
	elseif slot2_1 == SYSTEM_CHALLENGE then
		slot8 = getProxy(ChallengeProxy):getUserChallengeInfo(slot0_1.contextData.mode)
		slot1.ChallengeInfo = slot8

		slot0_1.viewComponent:setChapter(slot8)

		slot9 = slot8:getRegularFleet()
		slot1.CommanderList = slot9:buildBattleBuffList()
		slot10 = _.values(slot9:getCommanders())
		slot11 = {}
		slot12 = slot9:getShipsByTeam(TeamType.Main, false)
		slot13 = slot9:getShipsByTeam(TeamType.Vanguard, false)
		slot14 = {}
		slot15 = slot8:getSubmarineFleet()
		slot14 = slot15:getShipsByTeam(TeamType.Submarine, false)

		if #slot14 > 0 then
			slot1.SubFlag = 1
			slot1.TotalSubAmmo = 1
			slot11 = _.values(slot15:getCommanders())
			slot1.SubCommanderList = slot15:buildBattleBuffList()
		else
			slot1.SubFlag = 0
			slot1.TotalSubAmmo = 0
		end

		slot0_1.mainShips = {}

		slot16 = function(slot0, slot1, slot2)
			local slot3, slot4, slot5
			slot3 = slot0.id
			slot4 = slot0.hpRant * 0.0001

			if table.contains(slot5_1, slot3) then
				BattleVertify.cloneShipVertiry = true
			end

			slot5_1[#slot5_1 + 1] = slot3
			slot5 = slot1_0(slot2_1, slot0, slot1)
			slot5.initHPRate = slot4

			table.insert(slot0_1.mainShips, slot0)
			table.insert(slot2, slot5)
		end

		for slot20, slot21 in ipairs(slot12) do
			slot16(slot21, slot10, slot1.MainUnitList)
		end

		for slot20, slot21 in ipairs(slot13) do
			slot16(slot21, slot10, slot1.VanguardUnitList)
		end

		for slot20, slot21 in ipairs(slot14) do
			slot16(slot21, slot11, slot1.SubUnitList)
		end

		slot0_1.viewComponent:setFleet(slot12, slot13, slot14)
	elseif slot2_1 == SYSTEM_WORLD then
		slot6 = nowWorld()
		slot7 = slot6:GetActiveMap()
		slot8 = slot7:GetFleet()
		slot10 = slot7:GetCell(slot8.row, slot8.column):GetStageEnemy()

		if slot0_1.contextData.hpRate then
			slot1.RepressInfo = {
				repressEnemyHpRant = slot0_1.contextData.hpRate
			}
		end

		slot16 = slot10
		slot1.AffixBuffList = table.mergeArray(slot10:GetBattleLuaBuffs(), slot7:GetBattleLuaBuffs(WorldMap.FactionEnemy, slot16))

		slot11 = function(slot0)
			local slot1
			slot1 = {}

			for slot5, slot6 in ipairs(slot0) do
				table.insert(slot1, {
					id = ys.Battle.BattleDataFunction.SkillTranform(slot2_1, slot6.id),
					level = slot6.level
				})
			end

			return slot1
		end

		slot1.DefeatCount = slot8:getDefeatCount()
		slot1.ChapterBuffIDs, slot1.CommanderList = slot7:getFleetBattleBuffs(slot8, true)
		slot1.MapAuraSkills = slot7:GetChapterAuraBuffs()
		slot1.MapAuraSkills = slot11(slot1.MapAuraSkills)
		slot1.MapAidSkills = {}

		for slot16, slot17 in pairs(slot7:GetChapterAidBuffs()) do
			table.insert(slot1.AidUnitList, slot1_0(slot2_1, WorldConst.FetchShipVO(slot16.id), _.values(slot7:GetFleet(slot16.fleetId):getCommanders(true))))

			slot1.MapAidSkills = table.mergeArray(slot1.MapAidSkills, slot11(slot17))
		end

		slot13 = slot8:GetTeamShipVOs(TeamType.Main, false)
		slot14 = slot8:GetTeamShipVOs(TeamType.Vanguard, false)
		slot15 = {}
		slot16 = _.values(slot8:getCommanders(true))
		slot17 = {}
		slot18 = slot6:GetSubAidFlag()

		if slot18 == true then
			slot19 = slot7:GetSubmarineFleet()
			slot1.SubFlag = 1
			slot1.TotalSubAmmo = 1
			slot15 = slot19:GetTeamShipVOs(TeamType.Submarine, false)
			slot17 = _.values(slot19:getCommanders(true))
			slot20, slot1.SubCommanderList = slot7:getFleetBattleBuffs(slot19, true)
		else
			slot1.SubFlag = 0

			if slot18 ~= ys.Battle.BattleConst.SubAidFlag.AID_EMPTY then
				slot1.TotalSubAmmo = 0
			end
		end

		slot0_1.mainShips = {}

		for slot22, slot23 in ipairs(slot13) do
			slot24 = slot23.id
			slot25 = WorldConst.FetchWorldShip(slot23.id).hpRant * 0.0001

			if table.contains(slot5_1, slot24) then
				BattleVertify.cloneShipVertiry = true
			end

			slot5_1[#slot5_1 + 1] = slot24
			slot26_1 = slot1_0(slot2_1, slot23, slot16)
			slot26_1.initHPRate = slot25

			table.insert(slot0_1.mainShips, slot23)
			table.insert(slot1.MainUnitList, slot26_1)
		end

		for slot22, slot23 in ipairs(slot14) do
			slot24 = slot23.id
			slot25 = WorldConst.FetchWorldShip(slot23.id).hpRant * 0.0001

			if table.contains(slot5_1, slot24) then
				BattleVertify.cloneShipVertiry = true
			end

			slot5_1[#slot5_1 + 1] = slot24
			slot26_1 = slot1_0(slot2_1, slot23, slot16)
			slot26_1.initHPRate = slot25

			table.insert(slot0_1.mainShips, slot23)
			table.insert(slot1.VanguardUnitList, slot26_1)
		end

		for slot22, slot23 in ipairs(slot15) do
			slot24 = slot23.id
			slot25 = WorldConst.FetchWorldShip(slot23.id).hpRant * 0.0001

			if table.contains(slot5_1, slot24) then
				BattleVertify.cloneShipVertiry = true
			end

			slot5_1[#slot5_1 + 1] = slot24
			slot26_1 = slot1_0(slot2_1, slot23, slot17)
			slot26_1.initHPRate = slot25

			table.insert(slot0_1.mainShips, slot23)
			table.insert(slot1.SubUnitList, slot26_1)
		end

		slot0_1.viewComponent:setFleet(slot13, slot14, slot15)

		slot19 = pg.expedition_data_template[slot0_1.contextData.stageId]

		if slot19.difficulty == ys.Battle.BattleConst.Difficulty.WORLD then
			slot1.WorldMapId = slot7.config.expedition_map_id
			slot1.WorldLevel = WorldConst.WorldLevelCorrect(slot7.config.expedition_level, slot19.type)
		end
	elseif slot2_1 == SYSTEM_WORLD_BOSS then
		slot7 = nowWorld():GetBossProxy()
		slot8 = slot0_1.contextData.bossId
		slot9 = slot7:GetFleet(slot8)
		slot10 = slot7:GetBossById(slot8)

		if slot0_1.contextData.hpRate then
			slot1.RepressInfo = {
				repressEnemyHpRant = slot0_1.contextData.hpRate
			}
		end

		slot11 = _.values(slot9:getCommanders())
		slot1.CommanderList = slot9:buildBattleBuffList()
		slot0_1.mainShips = slot4_1:getShipsByFleet(slot9)
		slot12 = {}
		slot13 = {}
		slot14 = {}

		for slot19, slot20 in ipairs(slot9:getTeamByName(TeamType.Main)) do
			if table.contains(slot5_1, slot20) then
				BattleVertify.cloneShipVertiry = true
			end

			slot5_1[#slot5_1 + 1] = slot20
			slot21 = slot4_1:getShipById(slot20)
			slot22 = slot1_0(slot2_1, slot21, slot11)

			table.insert(slot12, slot21)
			table.insert(slot1.MainUnitList, slot22)
		end

		for slot20, slot21 in ipairs(slot9:getTeamByName(TeamType.Vanguard)) do
			if table.contains(slot5_1, slot21) then
				BattleVertify.cloneShipVertiry = true
			end

			slot5_1[#slot5_1 + 1] = slot21
			slot22 = slot4_1:getShipById(slot21)
			slot23 = slot1_0(slot2_1, slot22, slot11)

			table.insert(slot13, slot22)
			table.insert(slot1.VanguardUnitList, slot23)
		end

		slot0_1.viewComponent:setFleet(slot12, slot13, slot14)

		slot1.MapAidSkills = {}

		if slot10 and slot10:IsSelf() then
			slot17, slot18, slot19 = slot7.GetSupportValue()

			if slot17 then
				table.insert(slot1.MapAidSkills, {
					level = 1,
					id = slot19
				})
			end
		end
	elseif slot2_1 == SYSTEM_HP_SHARE_ACT_BOSS or slot2_1 == SYSTEM_ACT_BOSS or slot2_1 == SYSTEM_ACT_BOSS_SP or slot2_1 == SYSTEM_BOSS_EXPERIMENT then
		if slot0_1.contextData.mainFleetId then
			local slot27_1
			slot7 = getProxy(FleetProxy):getActivityFleets()[slot0_1.contextData.actId]
			slot8 = slot7[slot0_1.contextData.mainFleetId]
			slot9 = _.values(slot8:getCommanders())
			slot1.CommanderList = slot8:buildBattleBuffList()
			slot0_1.mainShips = {}
			slot10 = {}
			slot11 = {}
			slot12 = {}

			slot13 = function(slot0, slot1, slot2, slot3)
				local slot4, slot5
				if table.contains(slot5_1, slot0) then
					BattleVertify.cloneShipVertiry = true
				end

				slot5_1[#slot5_1 + 1] = slot0
				slot4 = slot4_1:getShipById(slot0)
				slot5 = slot1_0(slot2_1, slot4, slot1)

				table.insert(slot0_1.mainShips, slot4)
				table.insert(slot3, slot4)
				table.insert(slot2, slot5)
			end

			slot15 = slot8:getTeamByName(TeamType.Vanguard)

			for slot19, slot20 in ipairs(slot8:getTeamByName(TeamType.Main)) do
				slot13(slot20, slot9, slot1.MainUnitList, slot10)
			end

			for slot19, slot20 in ipairs(slot15) do
				slot13(slot20, slot9, slot1.VanguardUnitList, slot11)
			end

			slot16 = slot7[slot0_1.contextData.mainFleetId + 10]
			slot17 = _.values(slot16:getCommanders())

			for slot22, slot23 in ipairs(slot16:getTeamByName(TeamType.Submarine)) do
				slot13(slot23, slot17, slot1.SubUnitList, slot12)
			end

			slot20 = getProxy(PlayerProxy):getRawData()
			slot21 = getProxy(ActivityProxy):getActivityById(slot0_1.contextData.actId)
			slot24 = pg.activity_event_worldboss[slot21:getConfig("config_id")].use_oil_limit[slot0_1.contextData.mainFleetId]
			slot25 = slot21:IsOilLimit(slot0_1.contextData.stageId)
			slot26_1 = 0
			slot27_1 = slot3.oil_cost > 0

			slot28 = function(slot0, slot1)
				local slot2
				if slot27_1 then
					slot2 = slot0:getEndCost().oil

					if slot1 > 0 then
						cost = math.clamp(slot1 - slot0:getStartCost().oil, 0, slot2)
					end

					slot26_1 = slot26_1 + slot2
				end
			end

			if slot2_1 == SYSTEM_ACT_BOSS_SP then
				slot29 = getProxy(ActivityProxy)
				slot30 = _.map(slot29:GetActivityBossRuntime(slot0_1.contextData.actId).buffIds, function (slot0)
					return ActivityBossBuff.New({
						configId = slot0
					})
				end)
				slot1.ExtraBuffList = _.map(_.select(slot30, function (slot0)
					return slot0:CastOnEnemy()
				end), function (slot0)
					return slot0:GetBuffID()
				end)
				slot1.ChapterBuffIDs = _.map(_.select(slot30, function (slot0)
					return not slot0:CastOnEnemy()
				end), function (slot0)
					return slot0:GetBuffID()
				end)
			else
				slot28(slot8, slot25 and slot24[1] or 0)
				slot28(slot16, slot25 and slot24[2] or 0)
			end

			if slot16:isLegalToFight() == true and (slot2_1 == SYSTEM_BOSS_EXPERIMENT or slot26_1 <= slot20.oil) then
				slot1.SubFlag = 1
				slot1.TotalSubAmmo = 1
			end

			slot1.SubCommanderList = slot16:buildBattleBuffList()

			slot0_1.viewComponent:setFleet(slot10, slot11, slot12)
		end
	elseif slot2_1 == SYSTEM_GUILD then
		slot8 = getProxy(GuildProxy):getRawData():GetActiveEvent():GetBossMission()
		slot9 = slot8:GetMainFleet()
		slot10 = _.values(slot9:getCommanders())
		slot1.CommanderList = slot9:BuildBattleBuffList()
		slot0_1.mainShips = {}
		slot11 = {}
		slot12 = {}
		slot13 = {}

		slot14 = function(slot0, slot1, slot2, slot3)
			local slot4
			slot4 = slot1_0(slot2_1, slot0, slot1)

			table.insert(slot0_1.mainShips, slot0)
			table.insert(slot3, slot0)
			table.insert(slot2, slot4)
		end

		slot15 = {}
		slot16 = {}

		for slot21, slot22 in pairs(slot9:GetShips()) do
			slot23 = slot22.ship

			if slot23:getTeamType() == TeamType.Main then
				table.insert(slot15, slot23)
			elseif slot23:getTeamType() == TeamType.Vanguard then
				table.insert(slot16, slot23)
			end
		end

		for slot21, slot22 in ipairs(slot15) do
			slot14(slot22, slot10, slot1.MainUnitList, slot11)
		end

		for slot21, slot22 in ipairs(slot16) do
			slot14(slot22, slot10, slot1.VanguardUnitList, slot12)
		end

		slot18 = slot8:GetSubFleet()
		slot19 = _.values(slot18:getCommanders())
		slot20 = {}

		for slot25, slot26 in pairs(slot18:GetShips()) do
			slot27 = slot26.ship

			if slot27:getTeamType() == TeamType.Submarine then
				table.insert(slot20, slot27)
			end
		end

		for slot25, slot26 in ipairs(slot20) do
			slot14(slot26, slot19, slot1.SubUnitList, slot13)
		end

		if #slot13 > 0 then
			slot1.SubFlag = 1
			slot1.TotalSubAmmo = 1
		end

		slot1.SubCommanderList = slot18:BuildBattleBuffList()

		slot0_1.viewComponent:setFleet(slot11, slot12, slot13)
	elseif slot2_1 == SYSTEM_BOSS_RUSH or slot2_1 == SYSTEM_BOSS_RUSH_EX or slot2_1 == SYSTEM_BOSS_RUSH_COLLABRATE then
		local slot29_1
		slot7 = getProxy(ActivityProxy):getActivityById(slot0_1.contextData.actId):GetSeriesData()

		assert(slot7)

		slot10, slot11 = slot7:GetStageFleets(slot7:GetMode(), slot7:GetStaegLevel() + 1)
		slot13 = getProxy(FleetProxy):getActivityFleets()[slot0_1.contextData.actId]
		slot0_1.mainShips = {}
		slot14 = {}
		slot15 = {}
		slot16 = {}

		slot17 = function(slot0, slot1, slot2, slot3)
			local slot4, slot5
			if table.contains(slot5_1, slot0) then
				BattleVertify.cloneShipVertiry = true
			end

			slot5_1[#slot5_1 + 1] = slot0
			slot4 = slot4_1:getShipById(slot0)
			slot5 = slot1_0(slot2_1, slot4, slot1)

			table.insert(slot0_1.mainShips, slot4)
			table.insert(slot3, slot4)
			table.insert(slot2, slot5)
		end

		slot18 = slot13[slot10]
		slot19 = _.values(slot18:getCommanders())
		slot1.CommanderList = slot18:buildBattleBuffList()
		slot21 = slot18:getTeamByName(TeamType.Vanguard)

		for slot25, slot26 in ipairs(slot18:getTeamByName(TeamType.Main)) do
			slot17(slot26, slot19, slot1.MainUnitList, slot14)
		end

		for slot25, slot26 in ipairs(slot21) do
			slot17(slot26, slot19, slot1.VanguardUnitList, slot15)
		end

		slot22 = slot13[slot11]
		slot23 = _.values(slot22:getCommanders())
		slot1.SubCommanderList = slot22:buildBattleBuffList()

		for slot28, slot29_1 in ipairs(slot22:getTeamByName(TeamType.Submarine)) do
			slot17(slot29_1, slot23, slot1.SubUnitList, slot16)
		end

		slot26 = getProxy(PlayerProxy):getRawData()
		slot28 = slot7:GetOilLimit()
		slot29_1 = slot3.oil_cost > 0

		slot30 = function(slot0, slot1)
			local slot2, slot3, slot4
			slot2 = 0

			if slot29_1 then
				slot3 = slot0:getStartCost().oil
				slot4 = slot0:getEndCost().oil
				slot2 = slot4

				if slot1 > 0 then
					slot2 = math.clamp(slot1 - slot3, 0, slot4)
				end
			end

			return slot2
		end

		slot27 = 0 + slot30(slot18, slot28[1]) + slot30(slot22, slot28[2])

		if slot22:isLegalToFight() == true and slot27 <= slot26.oil then
			slot1.SubFlag = 1
			slot1.TotalSubAmmo = 1
		end

		slot0_1.viewComponent:setFleet(slot14, slot15, slot16)

		if slot2_1 == SYSTEM_BOSS_RUSH_COLLABRATE then
			slot1.ChapterBuffIDs = {}
			slot1.DALAidBuffIDs = {}
			slot31 = slot7:getConfig("aid_buff")

			if slot7:GetBossHpRate() <= slot31[1] then
				table.insert(slot1.DALAidBuffIDs, slot31[2])
			end
		end
	elseif slot2_1 == SYSTEM_LIMIT_CHALLENGE then
		local slot25_1
		slot1.ExtraBuffList = AcessWithinNull(pg.expedition_constellation_challenge_template[LimitChallengeConst.GetChallengeIDByStageID(slot0_1.contextData.stageId)], "buff_id")
		slot10 = getProxy(FleetProxy)
		slot11 = slot10:getFleetById(FleetProxy.CHALLENGE_FLEET_ID)
		slot12 = slot10:getFleetById(FleetProxy.CHALLENGE_SUB_FLEET_ID)
		slot0_1.mainShips = {}
		slot13 = {}
		slot14 = {}
		slot15 = {}

		slot16 = function(slot0, slot1, slot2, slot3)
			local slot4, slot5
			if table.contains(slot5_1, slot0) then
				BattleVertify.cloneShipVertiry = true
			end

			slot5_1[#slot5_1 + 1] = slot0
			slot4 = slot4_1:getShipById(slot0)
			slot5 = slot1_0(slot2_1, slot4, slot1)

			table.insert(slot0_1.mainShips, slot4)
			table.insert(slot3, slot4)
			table.insert(slot2, slot5)
		end

		slot17 = _.values(slot11:getCommanders())
		slot1.CommanderList = slot11:buildBattleBuffList()
		slot19 = slot11:getTeamByName(TeamType.Vanguard)

		for slot23, slot24 in ipairs(slot11:getTeamByName(TeamType.Main)) do
			slot16(slot24, slot17, slot1.MainUnitList, slot13)
		end

		for slot23, slot24 in ipairs(slot19) do
			slot16(slot24, slot17, slot1.VanguardUnitList, slot14)
		end

		slot20 = _.values(slot12:getCommanders())
		slot1.SubCommanderList = slot12:buildBattleBuffList()

		for slot25_1, slot26 in ipairs(slot12:getTeamByName(TeamType.Submarine)) do
			slot16(slot26, slot20, slot1.SubUnitList, slot15)
		end

		slot23 = getProxy(PlayerProxy):getRawData()
		slot25_1 = slot3.oil_cost > 0

		slot26 = function(slot0, slot1)
			local slot2, slot3, slot4
			slot2 = 0

			if slot25_1 then
				slot3 = slot0:getStartCost().oil
				slot4 = slot0:getEndCost().oil
				slot2 = slot4

				if slot1 > 0 then
					slot2 = math.clamp(slot1 - slot3, 0, slot4)
				end
			end

			return slot2
		end

		slot24 = 0 + slot26(slot11, 0) + slot26(slot12, 0)

		if slot12:isLegalToFight() == true and slot24 <= slot23.oil then
			slot1.SubFlag = 1
			slot1.TotalSubAmmo = 1
		end

		slot0_1.viewComponent:setFleet(slot13, slot14, slot15)
	elseif slot2_1 == SYSTEM_CARDPUZZLE then
		slot6 = {}
		slot7 = {}
		slot8 = slot0_1.contextData.relics

		for slot12, slot13 in ipairs(slot0_1.contextData.cardPuzzleFleet) do
			slot14 = slot2_0(slot13, slot8)
			slot15 = slot14.fleetIndex

			if slot15 == 1 then
				table.insert(slot7, slot14)
				table.insert(slot1.VanguardUnitList, slot14)
			elseif slot15 == 2 then
				table.insert(slot6, slot14)
				table.insert(slot1.MainUnitList, slot14)
			end
		end

		slot1.CardPuzzleCardIDList = slot0_1.contextData.cards
		slot1.CardPuzzleCommonHPValue = slot0_1.contextData.hp
		slot1.CardPuzzleRelicList = slot8
		slot1.CardPuzzleCombatID = slot0_1.contextData.puzzleCombatID
	elseif slot2_1 == SYSTEM_BOSS_SINGLE or slot2_1 == SYSTEM_BOSS_SINGLE_VARIABLE then
		if slot0_1.contextData.mainFleetId then
			local slot24_1, slot25_1_1
			slot7 = getProxy(FleetProxy):getActivityFleets()[slot0_1.contextData.actId]
			slot8 = slot7[slot0_1.contextData.mainFleetId]
			slot9 = _.values(slot8:getCommanders())
			slot1.CommanderList = slot8:buildBattleBuffList()
			slot0_1.mainShips = {}
			slot10 = {}
			slot11 = {}
			slot12 = {}

			slot13 = function(slot0, slot1, slot2, slot3)
				local slot4, slot5
				if table.contains(slot5_1, slot0) then
					BattleVertify.cloneShipVertiry = true
				end

				slot5_1[#slot5_1 + 1] = slot0
				slot4 = slot4_1:getShipById(slot0)
				slot5 = slot1_0(slot2_1, slot4, slot1)

				table.insert(slot0_1.mainShips, slot4)
				table.insert(slot3, slot4)
				table.insert(slot2, slot5)
			end

			slot15 = slot8:getTeamByName(TeamType.Vanguard)

			for slot19, slot20 in ipairs(slot8:getTeamByName(TeamType.Main)) do
				slot13(slot20, slot9, slot1.MainUnitList, slot10)
			end

			for slot19, slot20 in ipairs(slot15) do
				slot13(slot20, slot9, slot1.VanguardUnitList, slot11)
			end

			slot17 = slot7[slot0_1.contextData.mainFleetId + (slot2_1 == SYSTEM_BOSS_SINGLE_VARIABLE and 100 or 10)]

			if slot17 then
				slot18 = _.values(slot17:getCommanders())

				for slot23, slot24_1 in ipairs(slot17:getTeamByName(TeamType.Submarine)) do
					slot13(slot24_1, slot18, slot1.SubUnitList, slot12)
				end
			end

			slot19 = getProxy(PlayerProxy):getRawData()
			slot20 = getProxy(ActivityProxy):getActivityById(slot0_1.contextData.actId)
			slot1.ChapterBuffIDs = slot20:GetBuffIdsByStageId(slot0_1.contextData.stageId)
			slot21 = pg.strategy_data_template

			if slot0_1.contextData.variableBuffList then
				for slot25_1_1, slot26 in ipairs(slot0_1.contextData.variableBuffList) do
					table.insert(slot1.ChapterBuffIDs, slot21[slot26].buff_id)
				end
			end

			slot23 = slot20:GetEnemyDataByStageId(slot0_1.contextData.stageId):GetOilLimit()
			slot24_1 = 0
			slot25_1_1 = slot3.oil_cost > 0

			slot26 = function(slot0, slot1)
				local slot2
				if slot25_1_1 then
					slot2 = slot0:getEndCost().oil

					if slot1 > 0 then
						cost = math.clamp(slot1 - slot0:getStartCost().oil, 0, slot2)
					end

					slot24_1 = slot24_1 + slot2
				end
			end

			slot26(slot8, slot23[1] or 0)

			if slot17 then
				slot26(slot17, slot23[2] or 0)

				if slot17:isLegalToFight() == true and slot24_1 <= slot19.oil then
					slot1.SubFlag = 1
					slot1.TotalSubAmmo = 1
				end

				slot1.SubCommanderList = slot17:buildBattleBuffList()
			end

			slot0_1.viewComponent:setFleet(slot10, slot11, slot12)
		end
	elseif slot2_1 == SYSTEM_SCENARIO_SUB_STRIKE then
		slot6_1 = {}
		slot0_1.mainShips = {}
		slot8 = getProxy(ChapterProxy)
		slot9 = slot8:getActiveChapter()
		slot10 = slot0_1.viewComponent

		slot10:setChapter(slot9)

		slot10 = slot0_1.viewComponent

		slot10:setFleet(nil, nil, slot6_1)

		slot10 = slot9:getChapterSupportFleet();

		(function (slot0, slot1, slot2)
			local slot8, slot9
			for slot6, slot7 in ipairs(slot0) do
				if table.contains(slot5_1, slot7) then
					BattleVertify.cloneShipVertiry = true
				end

				slot5_1[#slot5_1 + 1] = slot7
				slot8 = slot4_1:getShipById(slot7)
				slot9 = slot1_0(slot2_1, slot8, nil)

				table.insert(slot1, slot8)
				table.insert(slot0_1.mainShips, slot8)
				table.insert(slot2, slot9)
			end
		end)(slot10:getTeamByName(TeamType.Submarine), slot6_1, slot1.SubUnitList)
	elseif slot0_1.contextData.mainFleetId then
		slot6_1 = slot2_1 == SYSTEM_DUEL
		slot7 = getProxy(FleetProxy)
		slot8, slot9 = nil
		slot8 = slot7:getFleetById(slot0_1.contextData.mainFleetId)
		slot0_1.mainShips = slot4_1:getShipsByFleet(slot8)
		slot10 = {}
		slot11 = {}
		slot12 = {}

		slot13 = function(slot0, slot1, slot2)
			local slot8, slot9
			for slot6, slot7 in ipairs(slot0) do
				if table.contains(slot5_1, slot7) then
					BattleVertify.cloneShipVertiry = true
				end

				slot5_1[#slot5_1 + 1] = slot7
				slot8 = slot4_1:getShipById(slot7)
				slot9 = slot1_0(slot2_1, slot8, nil, slot6_1)

				table.insert(slot1, slot8)
				table.insert(slot2, slot9)
			end
		end

		slot15 = slot8:getTeamByName(TeamType.Vanguard)
		slot16 = slot8:getTeamByName(TeamType.Submarine)

		slot13(slot8:getTeamByName(TeamType.Main), slot10, slot1.MainUnitList)
		slot13(slot15, slot11, slot1.VanguardUnitList)
		slot13(slot16, slot12, slot1.SubUnitList)
		slot0_1.viewComponent:setFleet(slot10, slot11, slot12)

		if BATTLE_DEBUG and BATTLE_FREE_SUBMARINE then
			slot9 = slot7:getFleetById(11)
			slot17 = slot9:getTeamByName(TeamType.Submarine)

			if #slot17 > 0 then
				slot1.SubFlag = 1
				slot1.TotalSubAmmo = 1
				slot18 = _.values(slot9:getCommanders())
				slot1.SubCommanderList = slot9:buildBattleBuffList()

				for slot23, slot24 in ipairs(slot17) do
					slot25 = slot4_1:getShipById(slot24)
					slot26 = slot1_0(slot2_1, slot25, slot18, slot6_1)

					table.insert(slot12, slot25)
					table.insert(slot1.SubUnitList, slot26)
				end
			end
		end
	end

	if slot2_1 == SYSTEM_WORLD then
		slot6 = nowWorld()
		slot7 = slot6:GetActiveMap()
		slot8 = slot7:GetFleet()
		slot10 = slot7:GetCell(slot8.row, slot8.column):GetStageEnemy()
		slot11 = pg.world_expedition_data[slot0_1.contextData.stageId]
		slot12 = slot6:GetWorldMapDifficultyBuffLevel()
		slot1.EnemyMapRewards = {
			slot12[1] * (1 + slot11.expedition_sairenvalueA / 10000),
			slot12[2] * (1 + slot11.expedition_sairenvalueB / 10000),
			slot12[3] * (1 + slot11.expedition_sairenvalueC / 10000)
		}
		slot1.FleetMapRewards = slot6:GetWorldMapBuffLevel()
	end

	slot1.RivalVanguardUnitList = {}
	slot1.RivalMainUnitList = {}
	slot6 = nil

	if slot2_1 == SYSTEM_DUEL and slot0_1.contextData.rivalId then
		slot7 = getProxy(MilitaryExerciseProxy)
		slot6 = slot7:getRivalById(slot0_1.contextData.rivalId)
		slot0_1.oldRank = slot7:getSeasonInfo()
	end

	if slot6 then
		slot1.RivalVO = slot6
		slot7 = 0

		for slot11, slot12 in ipairs(slot6.mainShips) do
			slot7 = slot7 + slot12.level
		end

		for slot11, slot12 in ipairs(slot6.vanguardShips) do
			slot7 = slot7 + slot12.level
		end

		BattleVertify = BattleVertify or {}
		BattleVertify.rivalLevel = slot7

		for slot11, slot12 in ipairs(slot6.mainShips) do
			if not slot12.hpRant or slot12.hpRant > 0 then
				slot13 = slot1_0(slot2_1, slot12, nil, true)

				if slot12.hpRant then
					slot13.initHPRate = slot12.hpRant * 0.0001
				end

				table.insert(slot1.RivalMainUnitList, slot13)
			end
		end

		for slot11, slot12 in ipairs(slot6.vanguardShips) do
			if not slot12.hpRant or slot12.hpRant > 0 then
				slot13 = slot1_0(slot2_1, slot12, nil, true)

				if slot12.hpRant then
					slot13.initHPRate = slot12.hpRant * 0.0001
				end

				table.insert(slot1.RivalVanguardUnitList, slot13)
			end
		end
	end

	slot7 = slot0_1.contextData.prefabFleet.main_unitList
	slot8 = slot0_1.contextData.prefabFleet.vanguard_unitList
	slot9 = slot0_1.contextData.prefabFleet.submarine_unitList

	if slot7 then
		for slot13, slot14 in ipairs(slot7) do
			slot15 = {}

			for slot19, slot20 in ipairs(slot14.equipment) do
				slot15[#slot15 + 1] = {
					skin = 0,
					id = slot20
				}
			end

			table.insert(slot1.MainUnitList, {
				id = slot14.id,
				tmpID = slot14.configId,
				skinId = slot14.skinId,
				level = slot14.level,
				equipment = slot15,
				properties = slot14.properties,
				baseProperties = slot14.properties,
				proficiency = {
					1,
					1,
					1
				},
				skills = slot14.skills
			})
		end
	end

	if slot8 then
		for slot13, slot14 in ipairs(slot8) do
			slot15 = {}

			for slot19, slot20 in ipairs(slot14.equipment) do
				slot15[#slot15 + 1] = {
					skin = 0,
					id = slot20
				}
			end

			table.insert(slot1.VanguardUnitList, {
				id = slot14.id,
				tmpID = slot14.configId,
				skinId = slot14.skinId,
				level = slot14.level,
				equipment = slot15,
				properties = slot14.properties,
				baseProperties = slot14.properties,
				proficiency = {
					1,
					1,
					1
				},
				skills = slot14.skills
			})
		end
	end

	if slot9 then
		for slot13, slot14 in ipairs(slot9) do
			slot15 = {}

			for slot19, slot20 in ipairs(slot14.equipment) do
				slot15[#slot15 + 1] = {
					skin = 0,
					id = slot20
				}
			end

			table.insert(slot1.SubUnitList, {
				id = slot14.id,
				tmpID = slot14.configId,
				skinId = slot14.skinId,
				level = slot14.level,
				equipment = slot15,
				properties = slot14.properties,
				baseProperties = slot14.properties,
				proficiency = {
					1,
					1,
					1
				},
				skills = slot14.skills
			})

			if slot2_1 == SYSTEM_SIMULATION and #slot1.SubUnitList > 0 then
				slot1.SubFlag = 1
				slot1.TotalSubAmmo = 1
			end
		end
	end
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.FINISH_STAGE_DONE,
		GAME.FINISH_STAGE_ERROR,
		GAME.STORY_BEGIN,
		GAME.STORY_END,
		GAME.END_GUIDE,
		GAME.START_GUIDE,
		GAME.PAUSE_BATTLE,
		GAME.RESUME_BATTLE,
		slot0_0.CLOSE_CHAT,
		GAME.QUIT_BATTLE,
		slot0_0.HIDE_ALL_BUTTONS,
		slot0_0.UPDATE_AUTO_COUNT
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11
	slot2 = slot1:getName()
	slot3 = slot1:getBody()
	slot4 = ys.Battle.BattleState.GetInstance()
	slot5 = slot0.contextData.system

	if slot2 == GAME.FINISH_STAGE_DONE then
		pg.MsgboxMgr.GetInstance():hide()

		slot6 = slot3.system

		if slot6 == SYSTEM_PROLOGUE then
			ys.Battle.BattleState.GetInstance():Deactive()
			slot0:sendNotification(GAME.CHANGE_SCENE, SCENE.CREATE_PLAYER)
		elseif slot6 == SYSTEM_PERFORM or slot6 == SYSTEM_SIMULATION then
			ys.Battle.BattleState.GetInstance():Deactive()
			slot0.viewComponent:exitBattle()

			if slot3.exitCallback then
				slot3.exitCallback()
			end
		else
			slot7 = BattleResultMediator.GetResultView(slot6)
			slot8 = {}

			if slot6 == SYSTEM_SCENARIO then
				slot8 = getProxy(ChapterProxy):getActiveChapter().operationBuffList
			end

			slot0:addSubLayers(Context.New({
				mediator = NewBattleResultMediator,
				viewComponent = NewBattleResultScene,
				data = {
					system = slot6,
					rivalId = slot0.contextData.rivalId,
					mainFleetId = slot0.contextData.mainFleetId,
					stageId = slot0.contextData.stageId,
					oldMainShips = slot0.mainShips or {},
					oldPlayer = slot0.player,
					oldRank = slot0.oldRank,
					statistics = slot3.statistics,
					score = slot3.score,
					drops = slot3.drops,
					bossId = slot3.bossId,
					name = slot3.name,
					prefabFleet = slot3.prefabFleet,
					commanderExps = slot3.commanderExps,
					actId = slot0.contextData.actId,
					result = slot3.result,
					extraDrops = slot3.extraDrops,
					extraBuffList = slot8,
					isLastBonus = slot3.isLastBonus,
					continuousBattleTimes = slot0.contextData.continuousBattleTimes,
					totalBattleTimes = slot0.contextData.totalBattleTimes,
					mode = slot0.contextData.mode,
					cmdArgs = slot0.contextData.cmdArgs,
					variableBuffList = slot0.contextData.variableBuffList,
					useVariableTicket = slot0.contextData.useVariableTicket
				}
			}))
		end
	elseif slot2 == GAME.STORY_BEGIN then
		slot4:Pause()
	elseif slot2 == GAME.STORY_END then
		slot4:Resume()
	elseif slot2 == GAME.START_GUIDE then
		slot4:Pause()
	elseif slot2 == GAME.END_GUIDE then
		slot4:Resume()
	elseif slot2 == GAME.PAUSE_BATTLE then
		if not slot4:IsPause() then
			slot0:onPauseBtn()
		end
	elseif slot2 == GAME.RESUME_BATTLE then
		slot4:Resume()
	elseif slot2 == GAME.FINISH_STAGE_ERROR then
		gcAll(true)

		slot6 = getProxy(ContextProxy)
		slot7 = slot6:getContextByMediator(DailyLevelMediator)
		slot8 = slot6:getContextByMediator(LevelMediator2)
		slot9 = slot6:getContextByMediator(ChallengeMainMediator)
		slot10 = slot6:getContextByMediator(ActivityBossMediatorTemplate)

		if slot7 then
			slot7:removeChild(slot7:getContextByMediator(PreCombatMediator))
		elseif slot9 then
			slot9:removeChild(slot9:getContextByMediator(ChallengePreCombatMediator))
		elseif slot8 then
			if slot5 == SYSTEM_DUEL then
				-- Nothing
			elseif slot5 == SYSTEM_SCENARIO then
				slot8:removeChild(slot8:getContextByMediator(ChapterPreCombatMediator))
			elseif slot5 ~= SYSTEM_PERFORM and slot5 ~= SYSTEM_SIMULATION then
				slot11 = slot8:getContextByMediator(PreCombatMediator)

				if slot11 then
					slot8:removeChild(slot11)
				end
			end
		elseif slot10 then
			slot11 = slot10:getContextByMediator(PreCombatMediator)

			if slot11 then
				slot10:removeChild(slot11)
			end
		end

		slot0:sendNotification(GAME.GO_BACK)
	elseif slot2 == slot0_0.CLOSE_CHAT then
		slot0.viewComponent:OnCloseChat()
	elseif slot2 == slot0_0.HIDE_ALL_BUTTONS then
		slot7 = ys.Battle.BattleState.GetInstance():GetProxyByName(ys.Battle.BattleDataProxy.__name)

		slot7:DispatchEvent(ys.Event.New(ys.Battle.BattleEvent.HIDE_INTERACTABLE_BUTTONS, {
			isActive = slot3
		}))
	elseif slot2 == GAME.QUIT_BATTLE then
		slot4:Stop()
	elseif slot2 == slot0_0.UPDATE_AUTO_COUNT then
		slot0:updateAutoCount(slot3)
	end
end

slot0_0.remove = function(slot0)
	pg.BrightnessMgr.GetInstance():SetScreenNeverSleep(false)
end

return slot0_0

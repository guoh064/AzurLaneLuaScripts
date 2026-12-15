local slot0_0
slot0_0 = class("LevelMediator2", import("..base.ContextMediator"))
slot0_0.ON_TRACKING = "LevelMediator2:ON_TRACKING"
slot0_0.ON_ELITE_TRACKING = "LevelMediator2:ON_ELITE_TRACKING"
slot0_0.ON_RETRACKING = "LevelMediator2:ON_RETRACKING"
slot0_0.ON_UPDATE_CUSTOM_FLEET = "LevelMediator2:ON_UPDATE_CUSTOM_FLEET"
slot0_0.ON_OP = "LevelMediator2:ON_OP"
slot0_0.ON_RESUME_SUBSTATE = "LevelMediator2:ON_RESUME_SUBSTATE"
slot0_0.ON_STAGE = "LevelMediator2:ON_STAGE"
slot0_0.ON_GO_TO_TASK_SCENE = "LevelMediator2:ON_GO_TO_TASK_SCENE"
slot0_0.ON_OPEN_EVENT_SCENE = "LevelMediator2:ON_OPEN_EVENT_SCENE"
slot0_0.ON_DAILY_LEVEL = "LevelMediator2:ON_DAILY_LEVEL"
slot0_0.ON_OPEN_MILITARYEXERCISE = "LevelMediator2:ON_OPEN_MILLITARYEXERCISE"
slot0_0.ON_OVERRIDE_CHAPTER = "LevelMediator2:ON_OVERRIDE_CHAPTER"
slot0_0.ON_TIME_UP = "LevelMediator2:ON_TIME_UP"
slot0_0.UPDATE_EVENT_LIST = "LevelMediator2:UPDATE_EVENT_LIST"
slot0_0.ON_START = "ON_START"
slot0_0.ON_ENTER_MAINLEVEL = "LevelMediator2:ON_ENTER_MAINLEVEL"
slot0_0.ON_DIDENTER = "LevelMediator2:ON_DIDENTER"
slot0_0.ON_PERFORM_COMBAT = "LevelMediator2.ON_PERFORM_COMBAT"
slot0_0.ON_SUPPORT_SUBMARINE = "LevelMediator2.ON_SUPPORT_SUBMARINE"
slot0_0.ON_ELITE_OEPN_DECK = "LevelMediator2:ON_ELITE_OEPN_DECK"
slot0_0.ON_ELITE_CLEAR = "LevelMediator2:ON_ELITE_CLEAR"
slot0_0.ON_ELITE_RECOMMEND = "LevelMediator2:ON_ELITE_RECOMMEND"
slot0_0.ON_ELITE_ADJUSTMENT = "LevelMediator2:ON_ELITE_ADJUSTMENT"
slot0_0.ON_SUPPORT_OPEN_DECK = "LevelMediator2:ON_SUPPORT_OPEN_DECK"
slot0_0.ON_ACTIVITY_MAP = "LevelMediator2:ON_ACTIVITY_MAP"
slot0_0.GO_ACT_SHOP = "LevelMediator2:GO_ACT_SHOP"
slot0_0.ON_SWITCH_NORMAL_MAP = "LevelMediator2:ON_SWITCH_NORMAL_MAP"
slot0_0.NOTICE_AUTOBOT_ENABLED = "LevelMediator2:NOTICE_AUTOBOT_ENABLED"
slot0_0.ON_EXTRA_RANK = "LevelMediator2:ON_EXTRA_RANK"
slot0_0.ON_STRATEGYING_CHAPTER = "LevelMediator2:ON_STRATEGYING_CHAPTER"
slot0_0.ON_SELECT_COMMANDER = "LevelMediator2:ON_SELECT_COMMANDER"
slot0_0.ON_SELECT_ELITE_COMMANDER = "LevelMediator2:ON_SELECT_ELITE_COMMANDER"
slot0_0.ON_COMMANDER_SKILL = "LevelMediator2:ON_COMMANDER_SKILL"
slot0_0.ON_SHIP_DETAIL = "LevelMediator2:ON_SHIP_DETAIL"
slot0_0.ON_CLICK_RECEIVE_REMASTER_TICKETS_BTN = "LevelMediator2:ON_CLICK_RECEIVE_REMASTER_TICKETS_BTN"
slot0_0.GET_REMASTER_TICKETS_DONE = "LevelMediator2:GET_REMASTER_TICKETS_DONE"
slot0_0.ON_FLEET_SHIPINFO = "LevelMediator2:ON_FLEET_SHIPINFO"
slot0_0.ON_STAGE_SHIPINFO = "LevelMediator2:ON_STAGE_SHIPINFO"
slot0_0.ON_SUPPORT_SHIPINFO = "LevelMediator2:ON_SUPPORT_SHIPINFO"
slot0_0.ON_COMMANDER_OP = "LevelMediator2:ON_COMMANDER_OP"
slot0_0.CLICK_CHALLENGE_BTN = "LevelMediator2:CLICK_CHALLENGE_BTN"
slot0_0.ON_SUBMIT_TASK = "LevelMediator2:ON_SUBMIT_TASK"
slot0_0.ON_VOTE_BOOK = "LevelMediator2:ON_VOTE_BOOK"
slot0_0.GET_CHAPTER_DROP_SHIP_LIST = "LevelMediator2:GET_CHAPTER_DROP_SHIP_LIST"
slot0_0.ON_CHAPTER_REMASTER_AWARD = "LevelMediator2:ON_CHAPTER_REMASTER_AWARD"
slot0_0.ON_BOSSRUSH_REMASTER_ACTIVITY = "LevelMediator2:ON_BOSSRUSH_REMASTER_ACTIVITY"
slot0_0.ENTER_WORLD = "LevelMediator2:ENTER_WORLD"
slot0_0.ON_OPEN_ACT_BOSS_BATTLE = "LevelMediator2:ON_OPEN_ACT_BOSS_BATTLE"
slot0_0.ON_BOSSRUSH_MAP = "LevelMediator2:ON_BOSSRUSH_MAP"
slot0_0.SHOW_ATELIER_BUFF = "LevelMediator2:SHOW_ATELIER_BUFF"
slot0_0.ON_SPITEM_CHANGED = "LevelMediator2:ON_SPITEM_CHANGED"
slot0_0.ON_BOSSSINGLE_MAP = "LevelMediator2:ON_BOSSSINGLE_MAP"
slot0_0.ON_CLUE_MAP = "LevelMediator2:ON_CLUE_MAP"
slot0_0.ON_COLLAB_BOSSRUSH_MAP = "LevelMediator2:ON_COLLAB_BOSSRUSH_MAP"
slot0_0.ON_UPDATE_LOWPRIORITY_TASK = "LevelMediator2:ON_UPDATE_LOWPRIORITY_TASK"
slot0_0.RECORD_ACTIVITY_PERMANENT_PROGRESS = "LevelMediator2:RECORD_ACTIVITY_PERMANENT_PROGRESS"

slot0_0.register = function(slot0_1)
	local slot1, slot6
	slot1 = getProxy(PlayerProxy)

	slot0_1:bind(slot0_0.RECORD_ACTIVITY_PERMANENT_PROGRESS, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.RECORD_ACTIVITY_PERMANENT_PROGRESS, {
			remasterId = slot1,
			callback = slot2
		})
	end)
	slot0_1:bind(slot0_0.GET_CHAPTER_DROP_SHIP_LIST, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.GET_CHAPTER_DROP_SHIP_LIST, {
			chapterId = slot1,
			callback = slot2
		})
	end)
	slot0_1:bind(slot0_0.ON_VOTE_BOOK, function (slot0, slot1)
	end)
	slot0_1:bind(slot0_0.ON_COMMANDER_OP, function (slot0, slot1, slot2)
		slot0_1.contextData.commanderOPChapter = slot2

		slot0_1:sendNotification(GAME.COMMANDER_FORMATION_OP, {
			data = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_SELECT_COMMANDER, function (slot0, slot1, slot2, slot3)
		FormationMediator.onSelectCommander(slot1, slot2)

		slot0_1.contextData.selectedChapterVO = slot3
	end)
	slot0_1:bind(slot0_0.ON_SELECT_ELITE_COMMANDER, function (slot0, slot1_2, slot2_2, slot3)
		local slot4, slot6, slot7, slot8, slot5_2
		slot4 = getProxy(ChapterProxy)
		slot5_2 = slot3.id
		slot0_1.contextData.editEliteChapter = slot5_2
		slot6 = slot3:getEliteFleetCommanders()[slot1_2]
		slot6 = slot6 or {}
		slot7 = nil

		if slot6[slot2_2] then
			slot7 = getProxy(CommanderProxy):getCommanderById(slot6[slot2_2])
		end

		slot8 = nil

		if slot6[slot2_2] then
			slot8 = getProxy(CommanderProxy):getCommanderById(slot6[slot2_2])
		end

		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.COMMANDERCAT, {
			maxCount = 1,
			mode = CommanderCatScene.MODE_SELECT,
			activeCommander = slot8,
			ignoredIds = {},
			fleetType = CommanderCatScene.FLEET_TYPE_HARD_CHAPTER,
			chapterId = slot5_2,
			onCommander = function (slot0)
				return true
			end,
			onSelected = function (slot0, slot1_3)
				slot0_1:sendNotification(GAME.SELECT_ELIT_CHAPTER_COMMANDER, {
					chapterId = slot5_2,
					index = slot1_2,
					pos = slot2_2,
					commanderId = slot0[1],
					callback = function ()
						slot1_3()
					end
				})
			end,
			onQuit = function (slot0_3)
				slot0_1:sendNotification(GAME.SELECT_ELIT_CHAPTER_COMMANDER, {
					commanderId = 0,
					chapterId = slot5_2,
					index = slot1_2,
					pos = slot2_2,
					callback = function ()
						slot0_3()
					end
				})
			end
		})
	end)
	slot0_1:RegisterTrackEvent()
	slot0_1:bind(slot0_0.ON_UPDATE_CUSTOM_FLEET, function (slot0, slot1)
		slot0_1:sendNotification(GAME.UPDATE_CUSTOM_FLEET, {
			chapterId = slot1.id
		})
	end)
	slot0_1:bind(slot0_0.ON_OP, function (slot0, slot1)
		slot0_1:sendNotification(GAME.CHAPTER_OP, slot1)
	end)
	slot0_1:bind(slot0_0.ON_SWITCH_NORMAL_MAP, function (slot0)
		local slot1
		slot1 = getProxy(ChapterProxy):GetLastNormalMap()

		if slot1 then
			slot0_1.viewComponent:setMap(slot1)
		end
	end)
	slot0_1:bind(slot0_0.ON_RESUME_SUBSTATE, function (slot0, slot1)
		slot0_1:loadSubState(slot1)
	end)
	slot0_1:bind(slot0_0.ON_STAGE, function (slot0)
		slot0_1:addSubLayers(Context.New({
			mediator = ChapterPreCombatMediator,
			viewComponent = ChapterPreCombatLayer
		}), false)
	end)
	slot0_1:bind(slot0_0.ON_OPEN_MILITARYEXERCISE, function ()
		if getProxy(ActivityProxy):getMilitaryExerciseActivity() then
			slot0_1:sendNotification(GAME.GO_SCENE, SCENE.MILITARYEXERCISE)
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_notStartOrEnd"))
		end
	end)
	slot0_1:bind(slot0_0.CLICK_CHALLENGE_BTN, function (slot0)
		if LOCK_LIMIT_CHALLENGE then
			slot0_1:sendNotification(GAME.GO_SCENE, SCENE.CHALLENGE_MAIN_SCENE)
		else
			slot0_1:sendNotification(GAME.GO_SCENE, SCENE.LIMIT_CHALLENGE)
		end
	end)
	slot0_1:bind(slot0_0.ON_DAILY_LEVEL, function (slot0)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.DAILYLEVEL)
	end)
	slot0_1:bind(slot0_0.ON_GO_TO_TASK_SCENE, function (slot0, slot1)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.TASK, slot1)
	end)
	slot0_1:bind(slot0_0.ON_OPEN_EVENT_SCENE, function ()
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.EVENT)
	end)
	slot0_1:bind(slot0_0.ON_OVERRIDE_CHAPTER, function ()
		getProxy(ChapterProxy):updateChapter(slot0_1.contextData.chapterVO)
	end)
	slot0_1:bind(slot0_0.ON_TIME_UP, function ()
		slot0_1:onTimeUp()
	end)
	slot0_1:bind(slot0_0.UPDATE_EVENT_LIST, function ()
		local slot1, slot2, slot3, slot0_2
		slot0_1.viewComponent:addbubbleMsgBox(function (slot0)
			slot0_1:OnEventUpdate(slot0)
		end)

		slot0_2 = getProxy(ChapterProxy):getActiveChapter(true)

		if slot0_2 and slot0_2:IsAutoFight() then
			slot1 = pg.GuildMsgBoxMgr.GetInstance()

			if slot1:GetShouldShowBattleTip() then
				slot2 = getProxy(GuildProxy)
				slot3 = slot2
				slot2 = slot2.getRawData(slot3)
				slot3 = slot2 and slot2:getWeeklyTask()

				if slot3 and slot3.id ~= 0 then
					getProxy(ChapterProxy):AddExtendChapterDataTable(slot0_2.id, "ListGuildEventNotify", slot3:GetPresonTaskId(), slot3:GetPrivateTaskName())
					pg.GuildMsgBoxMgr.GetInstance():CancelShouldShowBattleTip()
				end

				slot1:SubmitTask(function (slot0, slot1, slot2)
					if slot0 then
						getProxy(ChapterProxy):AddExtendChapterDataTable(slot0_2.id, "ListGuildEventAutoReceiveNotify", slot2, pg.task_data_template[slot2].desc)
					end
				end)
			end
		else
			slot0_1.viewComponent:addbubbleMsgBox(function (slot0)
				pg.GuildMsgBoxMgr.GetInstance():NotificationForBattle(slot0)
			end)
		end
	end)
	slot0_1:bind(slot0_0.ON_ELITE_CLEAR, function (slot0, slot1)
		local slot3, slot4
		slot3 = slot1.chapterVO

		slot3:clearEliterFleetByIndex(slot1.index)

		slot4 = getProxy(ChapterProxy)

		slot4:updateChapter(slot3)
		slot4:duplicateEliteFleet(slot3)
		slot0_1.viewComponent:RefreshFleetSelectView(slot3)
	end)
	slot0_1:bind(slot0_0.NOTICE_AUTOBOT_ENABLED, function (slot0, slot1)
		slot0_1:sendNotification(GAME.COMMON_FLAG, {
			flagID = BATTLE_AUTO_ENABLED
		})
	end)
	slot0_1:bind(slot0_0.ON_ELITE_RECOMMEND, function (slot0, slot1)
		local slot3, slot4
		slot3 = slot1.chapterVO
		slot4 = getProxy(ChapterProxy)

		slot4:eliteFleetRecommend(slot3, slot1.index)
		slot4:updateChapter(slot3)
		slot4:duplicateEliteFleet(slot3)
		slot0_1.viewComponent:RefreshFleetSelectView(slot3)
	end)
	slot0_1:bind(slot0_0.ON_ELITE_ADJUSTMENT, function (slot0, slot1)
		slot2 = getProxy(ChapterProxy)

		slot2:updateChapter(slot1)
		slot2:duplicateEliteFleet(slot1)
	end)
	slot0_1:bind(slot0_0.ON_ELITE_OEPN_DECK, function (slot0, slot1)
		local slot2, slot3, slot4, slot5, slot6, slot7, slot10, slot11, slot12, slot13, slot14
		slot2 = slot1.shipType
		slot3 = slot1.fleetIndex
		slot4 = slot1.shipVO
		slot5 = slot1.fleet
		slot6 = slot1.chapter
		slot7 = slot1.teamType
		slot10 = {}

		for slot14, slot15 in pairs(getProxy(BayProxy):getRawData()) do
			if not ShipType.ContainInLimitBundle(slot2, slot15:getShipType()) then
				table.insert(slot10, slot14)
			end
		end

		slot0_1.contextData.editEliteChapter = slot6.id
		slot11 = {}

		for slot15, slot16 in pairs(slot5) do
			table.insert(slot11, slot15.id)
		end

		slot12, slot13, slot14 = slot0_1:getDockCallbackFuncs(slot5, slot4, slot6, slot3)

		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.DOCKYARD, {
			selectedMin = 0,
			useBlackBlock = true,
			selectedMax = 1,
			energyDisplay = true,
			ignoredIds = slot10,
			leastLimitMsg = i18n("ship_formationMediator_leastLimit"),
			quitTeam = slot4 ~= nil,
			teamFilter = slot7,
			leftTopInfo = i18n("word_formation"),
			onShip = slot12,
			confirmSelect = slot13,
			onSelected = slot14,
			hideTagFlags = setmetatable({
				inElite = slot6:getConfig("formation")
			}, {
				__index = ShipStatus.TAG_HIDE_LEVEL
			}),
			otherSelectedIds = slot11
		})
	end)
	slot0_1:bind(slot0_0.ON_SUPPORT_OPEN_DECK, function (slot0, slot1)
		local slot2, slot3, slot4, slot5, slot6, slot9, slot10, slot11, slot12, slot13
		slot2 = slot1.shipType
		slot3 = slot1.shipVO
		slot4 = slot1.fleet
		slot5 = slot1.chapter
		slot6 = slot1.teamType
		slot9 = {}

		for slot13, slot14 in pairs(getProxy(BayProxy):getRawData()) do
			if not ShipType.ContainInLimitBundle(slot2, slot14:getShipType()) then
				table.insert(slot9, slot13)
			end
		end

		slot10 = {}

		for slot14, slot15 in pairs(slot4) do
			table.insert(slot10, slot14.id)
		end

		slot11, slot12, slot13 = slot0_1:getSupportDockCallbackFuncs(slot4, slot3, slot5)

		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.DOCKYARD, {
			selectedMin = 0,
			useBlackBlock = true,
			selectedMax = 1,
			energyDisplay = true,
			ignoredIds = slot9,
			leastLimitMsg = i18n("ship_formationMediator_leastLimit"),
			quitTeam = slot3 ~= nil,
			teamFilter = slot6,
			leftTopInfo = i18n("word_formation"),
			onShip = slot11,
			confirmSelect = slot12,
			onSelected = slot13,
			hideTagFlags = setmetatable({
				inSupport = slot5:getConfig("formation")
			}, {
				__index = ShipStatus.TAG_HIDE_SUPPORT
			}),
			otherSelectedIds = slot10
		})

		slot0_1.contextData.selectedChapterVO = slot5
	end)
	slot0_1:bind(slot0_0.ON_ACTIVITY_MAP, function (slot0, slot1)
		local slot3, slot2_2, slot4_2
		slot2_2 = getProxy(ChapterProxy)
		slot3, slot4_2 = slot2_2:getLastMapForActivity(slot1)

		if not slot3 or not slot2_2:getMapById(slot3):isUnlock() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

			return
		end

		slot0_1.viewComponent:ShowSelectedMap(slot3, function ()
			if slot4_2 then
				slot0_1.viewComponent:switchToChapter(slot2_2:getChapterById(slot4_2))
			end
		end)
	end)
	slot0_1:bind(slot0_0.ON_BOSSRUSH_MAP, function ()
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.BOSSRUSH_MAIN)
	end)
	slot0_1:bind(slot0_0.ON_BOSSSINGLE_MAP, function (slot0, slot1)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.OTHERWORLD_MAP, slot1)
	end)
	slot0_1:bind(slot0_0.ON_CLUE_MAP, function ()
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.CLUE_MAP)
	end)
	slot0_1:bind(slot0_0.ON_COLLAB_BOSSRUSH_MAP, function ()
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.BOSSRUSH_DAL_COLLAB)
	end)
	slot0_1:bind(slot0_0.GO_ACT_SHOP, function ()
		local slot0, slot1, slot2, slot3, slot4, slot5
		if slot0_1.contextData.map then
			slot0 = slot0_1.contextData.map
			slot1 = slot0
			slot0 = slot0.getConfig(slot1, "on_activity")

			if not slot0 then
				slot0 = nil
			end
		end

		slot1 = slot0 and slot0 ~= 0 and getProxy(ActivityProxy):getActivityById(slot0)
		slot2 = slot1 and not slot1:isEnd() and slot1:GetConfigClientSetting("PTID")
		slot3 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_LOTTERY)

		if slot3 and slot3:getConfig("config_client").resId == slot2 and not slot3:isEnd() then
			slot0_1:addSubLayers(Context.New({
				mediator = LotteryMediator,
				viewComponent = LotteryLayer,
				data = {
					activityId = slot3.id
				}
			}), false)

			return
		end

		slot4 = slot1:GetConfigClientPTActivity()
		slot5 = slot4 and getProxy(ActivityProxy):GetShopActivityByRes(slot4:GetPTDrop())
		slot5 = slot5 or nil

		if slot5 then
			slot0_1:sendNotification(GAME.GO_SCENE, SCENE.SHOP, {
				warp = NewShopsScene.TYPE_ACTIVITY,
				actId = slot5.id
			})
		end
	end)
	slot0_1:bind(slot0_0.SHOW_ATELIER_BUFF, function (slot0, slot1)
		if slot1 then
			slot0_1:addSubLayers(Context.New({
				mediator = AterialYumiaCoreBuffMediator,
				viewComponent = AterialYumiaCoreBuffLayer
			}))
		else
			slot0_1:addSubLayers(Context.New({
				mediator = AtelierBuffMediator,
				viewComponent = AtelierBuffLayer
			}))
		end
	end)
	slot0_1:bind(slot0_0.ON_SHIP_DETAIL, function (slot0, slot1)
		slot0_1.contextData.selectedChapterVO = slot1.chapter

		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.SHIPINFO, {
			shipId = slot1.id
		})
	end)
	slot0_1:bind(slot0_0.ON_FLEET_SHIPINFO, function (slot0, slot1)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.SHIPINFO, {
			shipId = slot1.shipId,
			shipVOs = slot1.shipVOs
		})

		slot0_1.contextData.editEliteChapter = slot1.chapter.id
	end)
	slot0_1:bind(slot0_0.ON_SUPPORT_SHIPINFO, function (slot0, slot1)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.SHIPINFO, {
			shipId = slot1.shipId,
			shipVOs = slot1.shipVOs
		})

		slot0_1.contextData.selectedChapterVO = slot1.chapter
	end)
	slot0_1:bind(slot0_0.ON_STAGE_SHIPINFO, function (slot0, slot1)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.SHIPINFO, {
			shipId = slot1.shipId,
			shipVOs = slot1.shipVOs
		})
	end)
	slot0_1:bind(slot0_0.ON_EXTRA_RANK, function (slot0)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.BILLBOARD, {
			page = PowerRank.TYPE_EXTRA_CHAPTER
		})
	end)
	slot0_1:bind(slot0_0.ON_STRATEGYING_CHAPTER, function (slot0)
		local slot1, slot4, slot2_2
		slot1 = getProxy(ChapterProxy)
		slot2_2 = slot1:getActiveChapter()

		assert(slot2_2)

		slot4 = pg.MsgboxMgr.GetInstance()

		slot4:ShowMsgBox({
			yesText = "text_forward",
			content = i18n("levelScene_chapter_is_activation", string.split(slot1:getMapById(slot2_2:getConfig("map")):getConfig("name"), "|")[1] .. ":" .. slot2_2:getConfig("chapter_name")),
			onYes = function ()
				slot0_1.viewComponent:switchToChapter(slot2_2)
			end,
			onNo = function ()
				slot0_1.contextData.chapterVO = slot2_2

				slot0_1.viewComponent:emit(LevelMediator2.ON_OP, {
					type = ChapterConst.OpRetreat,
					exittype = ChapterConst.ExitFromMap
				})
			end,
			onClose = function ()
			end,
			noBtnType = pg.MsgboxMgr.BUTTON_RETREAT
		})
	end)
	slot0_1:bind(slot0_0.ON_COMMANDER_SKILL, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = CommanderSkillMediator,
			viewComponent = CommanderSkillLayer,
			data = {
				skill = slot1
			}
		}))
	end)
	slot0_1:bind(slot0_0.ON_PERFORM_COMBAT, function (slot0, slot1, slot2, slot3)
		slot0_1:sendNotification(GAME.BEGIN_STAGE, {
			system = SYSTEM_PERFORM,
			stageId = slot1,
			exitCallback = slot2,
			memory = slot3
		})
	end)
	slot0_1:bind(slot0_0.ON_SUPPORT_SUBMARINE, function (slot0)
		slot0_1:sendNotification(GAME.BEGIN_STAGE, {
			system = SYSTEM_SCENARIO_SUB_STRIKE
		})
	end)
	slot0_1:bind(slot0_0.ON_CLICK_RECEIVE_REMASTER_TICKETS_BTN, function (slot0)
		slot0_1:sendNotification(GAME.GET_REMASTER_TICKETS)
	end)
	slot0_1:bind(slot0_0.ON_BOSSRUSH_REMASTER_ACTIVITY, function (slot0, slot1)
		slot0_1.bossRushRemasterActivityId = slot1

		slot0_1:sendNotification(GAME.ACTIVITY_PERMANENT_START, {
			activity_id = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_SUBMIT_TASK, function (slot0, slot1)
		slot0_1:sendNotification(GAME.SUBMIT_TASK, slot1)
	end)
	slot0_1:bind(slot0_0.ON_START, function (slot0)
		local slot1, slot2_2, slot3_2
		slot1 = getProxy(ChapterProxy):getActiveChapter()

		assert(slot1)

		slot2_2 = slot1.fleet
		slot3_2 = slot1:getStageId(slot2_2.line.row, slot2_2.line.column)

		seriesAsync({
			function (slot0_3)
				local slot1
				slot1 = {}

				for slot5, slot6 in pairs(slot2_2.ships) do
					table.insert(slot1, slot6)
				end

				Fleet.EnergyCheck(slot1, slot2_2.name, function (slot0)
					if slot0 then
						slot0_3()
					end
				end, function (slot0)
					if not slot0 then
						getProxy(ChapterProxy):StopAutoFight(ChapterConst.AUTOFIGHT_STOP_REASON.SHIP_ENERGY_LOW)
					end
				end)
			end,
			function (slot0)
				local slot3
				if getProxy(PlayerProxy):getRawData():GoldMax(1) then
					getProxy(ChapterProxy):StopAutoFight(ChapterConst.AUTOFIGHT_STOP_REASON.GOLD_MAX)

					slot3 = pg.MsgboxMgr.GetInstance()

					slot3:ShowMsgBox({
						content = i18n("gold_max_tip_title") .. i18n("resource_max_tip_battle"),
						onYes = slot0
					})
				else
					slot0()
				end
			end,
			function (slot0)
				slot0_1:sendNotification(GAME.BEGIN_STAGE, {
					system = SYSTEM_SCENARIO,
					stageId = slot3_2
				})
			end
		})
	end)
	slot0_1:bind(slot0_1.ON_ENTER_MAINLEVEL, function (slot0, slot1)
		slot0_1:DidEnterLevelMainUI(slot1)
	end)
	slot0_1:bind(slot0_1.ON_DIDENTER, function (slot0)
		slot0_1.viewComponent:emit(LevelMediator2.UPDATE_EVENT_LIST)
	end)
	slot0_1:bind(slot0_0.ENTER_WORLD, function (slot0)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.WORLD)
	end)
	slot0_1:bind(slot0_0.ON_CHAPTER_REMASTER_AWARD, function (slot0, slot1, slot2, slot3)
		slot0_1:sendNotification(GAME.CHAPTER_REMASTER_AWARD_RECEIVE, {
			chapterId = slot1,
			pos = slot2,
			actId = slot3
		})
	end)
	slot0_1:bind(slot0_0.ON_OPEN_ACT_BOSS_BATTLE, function (slot0)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.ACT_BOSS_BATTLE, {
			showAni = true
		})
	end)
	slot0_1:bind(LevelUIConst.OPEN_NORMAL_CONTINUOUS_WINDOW, function (slot0, slot1, slot2, slot3, slot4)
		slot0_1:DisplayContinuousWindow(slot1, _.map(slot2, function (slot0)
			local slot1
			slot1 = getProxy(FleetProxy):getFleetById(slot0)

			if not slot1 or slot1:getFleetType() == FleetType.Submarine then
				return
			end

			return slot1
		end), slot3, slot4)
	end)
	slot0_1:bind(LevelUIConst.OPEN_ELITE_CONTINUOUS_WINDOW, function (slot0, slot1, slot2, slot3)
		local slot5_2
		slot5_2 = getProxy(BayProxy):getRawData()

		slot0_1:DisplayContinuousWindow(slot1, _.map(slot1:getEliteFleetList(), function (slot0)
			if #slot0 == 0 or _.any(slot0, function (slot0)
				local slot1
				slot1 = slot5_2[slot0]

				return slot1 and slot1:getTeamType() == TeamType.Submarine
			end) then
				return
			end

			return TypedFleet.New({
				fleetType = FleetType.Normal,
				ship_list = slot0
			})
		end), slot2, slot3)
	end)
	slot0_1:bind(slot0_0.ON_UPDATE_LOWPRIORITY_TASK, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.UPDATE_LOW_PRIORITY_TASK_PROGRESS, {
			taskId = slot1
		})
	end)
	slot0_1:bind(EasterEggView.ON_CLICK_EASTER_EGG, function (slot0, slot1)
		slot0_1:sendNotification(GAME.PUZZLE_PIECE_OP, slot1)
	end)

	slot0_1.player = slot1:getData()

	slot0_1.viewComponent:updateRes(slot0_1.player)
	slot0_1.viewComponent:updateEvent(getProxy(EventProxy))
	slot0_1.viewComponent:updateFleet(getProxy(FleetProxy):GetRegularFleets())
	slot0_1.viewComponent:setShips(getProxy(BayProxy):getRawData())

	slot6 = getProxy(ActivityProxy)

	slot0_1.viewComponent:updateVoteBookBtn()
	slot0_1.viewComponent:setCommanderPrefabs(getProxy(CommanderProxy):getPrefabFleet())
	slot0_1.viewComponent:setEliteQuota(getProxy(DailyLevelProxy).eliteCount, pg.gameset.elite_quota.key_value)
	getProxy(ChapterProxy):updateActiveChapterShips()
	slot0_1.viewComponent:setSpecialOperationTickets(getProxy(BagProxy):getItemsByType(Item.SPECIAL_OPERATION_TICKET))
end

slot0_0.DidEnterLevelMainUI = function(slot0_1, slot1)
	local slot2, slot3, slot4
	slot0_1.viewComponent:setMap(slot1)

	if slot0_1.contextData.openChapterId then
		slot0_1.viewComponent.mapBuilder:ActionInvoke("TryOpenChapter", slot0_1.contextData.openChapterId)

		slot0_1.contextData.openChapterId = nil
	end

	slot2 = slot0_1.contextData.chapterVO

	if slot2 and slot2.active then
		slot0_1.viewComponent:switchToChapter(slot2)
	elseif slot0_1.contextData.map:isSkirmish() then
		slot3 = slot0_1.viewComponent

		slot3:ShowCurtains(true)

		slot3 = slot0_1.viewComponent

		slot3:doPlayAnim("TV01", function (slot0)
			go(slot0):SetActive(false)
			slot0_1.viewComponent:ShowCurtains(false)
		end)
	end

	if slot0_1.contextData.preparedTaskList and #slot0_1.contextData.preparedTaskList > 0 then
		for slot6, slot7 in ipairs(slot0_1.contextData.preparedTaskList) do
			slot0_1:sendNotification(GAME.SUBMIT_TASK, slot7)
		end

		table.clean(slot0_1.contextData.preparedTaskList)
	end

	if slot0_1.contextData.StopAutoFightFlag then
		slot3 = getProxy(ChapterProxy)
		slot4 = slot3:getActiveChapter()

		if slot4 then
			slot3:SetChapterAutoFlag(slot4.id, false)
			slot0_1.viewComponent:updateChapterVO(slot4, bit.bor(ChapterConst.DirtyAttachment, ChapterConst.DirtyStrategy))
		end

		slot0_1.contextData.StopAutoFightFlag = nil
	end

	slot0_1:TryEnterPendingChapter()
end

slot0_0.TryEnterPendingChapter = function(slot0)
	local slot1, slot2
	slot1 = slot0.contextData.pendingEnterChapterId

	if not slot1 then
		return
	end

	if not slot0.contextData.map or not slot0.viewComponent.mapBuilder then
		return
	end

	if slot0.contextData.chapterVO and slot0.contextData.chapterVO.id == slot1 then
		slot0.contextData.pendingEnterChapterId = nil

		return
	end

	slot2 = getProxy(ChapterProxy):getChapterById(slot1)

	if not slot2 or not slot2.active then
		return
	end

	slot0.contextData.pendingEnterChapterId = nil
	slot0.waitingTracking = nil

	slot0.viewComponent:resetLevelGrid()

	slot0.viewComponent.FirstEnterChapter = slot2.id

	slot0.viewComponent:switchToChapter(slot2)
end

slot0_0.RegisterTrackEvent = function(slot0_1)
	slot0_1:bind(slot0_0.ON_TRACKING, function (slot0, slot1, slot2, slot3, slot4, slot5)
		local slot6, slot7
		slot6 = getProxy(ChapterProxy):getChapterById(slot1, true)
		slot7 = getProxy(ChapterProxy):GetLastFleetIndex()

		slot0_1:sendNotification(GAME.TRACKING, {
			chapterId = slot1,
			fleetIds = slot7,
			loopFlag = slot2,
			operationItem = slot3,
			duties = slot4,
			autoFightFlag = slot5
		})
	end)
	slot0_1:bind(slot0_0.ON_ELITE_TRACKING, function (slot0, slot1, slot2, slot3, slot4, slot5)
		slot0_1:sendNotification(GAME.TRACKING, {
			chapterId = slot1,
			loopFlag = slot2,
			operationItem = slot3,
			duties = slot4,
			autoFightFlag = slot5
		})
	end)
	slot0_1:bind(slot0_0.ON_RETRACKING, function (slot0, slot1, slot2)
		local slot3, slot5
		slot3 = slot1.duties
		slot5 = slot1:GetActiveSPItemID()

		if slot1:getConfig("type") == Chapter.CustomFleet then
			slot0_1.viewComponent:emit(LevelMediator2.ON_ELITE_TRACKING, slot1.id, slot1.loopFlag, slot5, slot3, slot2)
		else
			slot0_1.viewComponent:emit(LevelMediator2.ON_TRACKING, slot1.id, slot1.loopFlag, slot5, slot3, slot2)
		end
	end)
end

slot0_0.NoticeVoteBook = function(slot0, slot1)
	slot1()
end

slot0_0.TryPlaySubGuide = function(slot0)
	slot0.viewComponent:tryPlaySubGuide()
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.ZERO_HOUR_OP_DONE,
		ChapterProxy.CHAPTER_UPDATED,
		ChapterProxy.CHAPTER_TIMESUP,
		PlayerProxy.UPDATED,
		DailyLevelProxy.ELITE_QUOTA_UPDATE,
		slot0_0.ON_TRACKING,
		slot0_0.ON_ELITE_TRACKING,
		slot0_0.ON_RETRACKING,
		GAME.TRACKING_DONE,
		GAME.TRACKING_ERROR,
		GAME.CHAPTER_OP_DONE,
		GAME.EVENT_LIST_UPDATE,
		GAME.BEGIN_STAGE_DONE,
		ActivityProxy.ACTIVITY_OPERATION_DONE,
		ActivityProxy.ACTIVITY_UPDATED,
		GAME.SUB_CHAPTER_REFRESH_DONE,
		GAME.SUB_CHAPTER_FETCH_DONE,
		CommanderProxy.PREFAB_FLEET_UPDATE,
		GAME.COOMMANDER_EQUIP_TO_FLEET_DONE,
		GAME.COMMANDER_ELIT_FORMATION_OP_DONE,
		GAME.SUBMIT_TASK_DONE,
		GAME.SUBMIT_ACTIVITY_TASK_DONE,
		LevelUIConst.CONTINUOUS_OPERATION,
		slot0_0.ON_SPITEM_CHANGED,
		GAME.GET_REMASTER_TICKETS_DONE,
		GAME.ACTIVITY_PERMANENT_START_DONE,
		VoteProxy.VOTE_ORDER_BOOK_DELETE,
		VoteProxy.VOTE_ORDER_BOOK_UPDATE,
		GAME.VOTE_BOOK_BE_UPDATED_DONE,
		BagProxy.ITEM_UPDATED,
		ChapterProxy.CHAPTER_AUTO_FIGHT_FLAG_UPDATED,
		ChapterProxy.CHAPTER_SKIP_PRECOMBAT_UPDATED,
		ChapterProxy.CHAPTER_REMASTER_INFO_UPDATED,
		GAME.CHAPTER_REMASTER_INFO_REQUEST_DONE,
		GAME.CHAPTER_REMASTER_AWARD_RECEIVE_DONE,
		GAME.STORY_UPDATE_DONE,
		GAME.STORY_END,
		GAME.START_CHAPTER_AUTO_DONE,
		GAME.END_CHAPTER_AUTO_DONE,
		GAME.ADD_CHAPTER_AUTO_TIME_DONE,
		ChapterAutoProxy.FINISH_UPDATE
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot4, slot3_1
	slot2 = slot1:getName()
	slot3_1 = slot1:getBody()

	if slot2 == GAME.ZERO_HOUR_OP_DONE then
		slot0_1.viewComponent:onZeroHourRefresh()
	elseif slot2 == GAME.BEGIN_STAGE_DONE then
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.COMBATLOAD, slot3_1)
	elseif slot2 == VoteProxy.VOTE_ORDER_BOOK_DELETE or VoteProxy.VOTE_ORDER_BOOK_UPDATE == slot2 then
		slot0_1.viewComponent:updateVoteBookBtn()
	elseif slot2 == PlayerProxy.UPDATED then
		slot0_1.viewComponent:updateRes(slot3_1)
	elseif slot2 == slot0_0.ON_TRACKING or slot2 == slot0_0.ON_ELITE_TRACKING or slot2 == slot0_0.ON_RETRACKING then
		slot0_1.viewComponent:emit(slot2, unpackEx(slot3_1))
	elseif slot2 == GAME.TRACKING_DONE then
		slot0_1.waitingTracking = nil

		if slot0_1.contextData.pendingEnterChapterId == slot3_1.id then
			slot0_1.contextData.pendingEnterChapterId = nil
		end

		slot0_1.viewComponent:resetLevelGrid()

		slot0_1.viewComponent.FirstEnterChapter = slot3_1.id

		slot0_1.viewComponent:switchToChapter(slot3_1)
	elseif slot2 == ChapterProxy.CHAPTER_UPDATED then
		slot0_1.viewComponent:updateChapterVO(slot3_1.chapter, slot3_1.dirty)
	elseif slot2 == GAME.COMMANDER_ELIT_FORMATION_OP_DONE then
		if slot0_1.contextData.commanderOPChapter then
			for slot8, slot9 in pairs(getProxy(ChapterProxy):getChapterById(slot3_1.chapterId):getEliteFleetCommanders()) do
				slot0_1.contextData.commanderOPChapter:setEliteFleetByIndex(slot8, {
					{
						TeamType.FormCommander,
						{
							pos = 1,
							id = slot9[1]
						}
					},
					{
						TeamType.FormCommander,
						{
							pos = 2,
							id = slot9[2]
						}
					}
				})
			end

			slot0_1.viewComponent:RefreshFleetSelectView(slot0_1.contextData.commanderOPChapter)
		end
	else
		if slot2 == GAME.CHAPTER_OP_DONE then
			local slot4_1, slot5_1
			slot4_1 = nil

			slot5_1 = function()
				local slot0, slot1
				if slot4_1 and coroutine.status(slot4_1) == "suspended" then
					slot0, slot1 = coroutine.resume(slot4_1)

					assert(slot0, debug.traceback(slot4_1, slot1))
				end
			end

			slot4_1 = coroutine.create(function ()
				local slot5, slot6, slot7, slot8, slot11, slot12, slot13, slot14, slot15, slot0_2, slot1_2, slot2_2, slot3_2, slot4_2
				slot0_2 = slot3_1.type
				slot1_2 = slot0_1.contextData.chapterVO
				slot2_2 = slot1_2:IsAutoFight()

				if slot0_2 == ChapterConst.OpRetreat and not slot3_1.id then
					slot1_2 = slot3_1.finalChapterLevelData

					if slot3_1.exittype and slot3_1.exittype == ChapterConst.ExitFromMap then
						slot0_1.viewComponent:setChapter(nil)
						slot0_1.viewComponent.mapBuilder:UpdateChapterTF(slot1_2.id)
						slot0_1:OnExitChapter(slot1_2, slot3_1.win, slot3_1.extendData)

						return
					end

					if slot1_2:existOni() then
						slot3_2 = slot1_2:checkOniState()

						if slot3_2 then
							slot0_1.viewComponent:displaySpResult(slot3_2, slot5_1)
							coroutine.yield()
						end
					end

					if slot1_2:isPlayingWithBombEnemy() then
						slot0_1.viewComponent:displayBombResult(slot5_1)
						coroutine.yield()
					end
				end

				slot3_2 = slot3_1.items
				slot4_2 = nil

				if slot3_2 and #slot3_2 > 0 then
					if slot0_2 == ChapterConst.OpBox then
						slot5 = slot1_2.fleet.line

						if pg.box_data_template[slot1_2:getChapterCell(slot5.row, slot5.column).attachmentId].type == ChapterConst.BoxDrop and ChapterConst.IsAtelierMap(slot0_1.contextData.map) then
							slot8 = _.filter(slot3_2, function (slot0)
								return slot0.type == DROP_TYPE_RYZA_DROP
							end)

							if #slot8 > 0 then
								slot4_2 = AwardInfoLayer.TITLE.RYZA
								slot11 = AtelierMaterial.New({
									configId = slot8[math.random(#slot8)].id
								}):GetVoices()

								if slot11 and #slot11 > 0 then
									slot12 = slot11[math.random(#slot11)]
									slot13, slot14, slot15 = ShipWordHelper.GetWordAndCV(slot12[1], slot12[2], nil, PLATFORM_CODE ~= PLATFORM_US)

									slot0_1.viewComponent:emit(LevelUIConst.ADD_TOAST_QUEUE, {
										iconScale = 0.75,
										Class = LevelStageAtelierMaterialToast,
										title = i18n("ryza_tip_toast_item_got"),
										desc = slot15,
										voice = slot14,
										icon = slot12[3]
									})
								end
							end
						end
					end

					seriesAsync({
						function (slot0)
							getProxy(ChapterProxy):AddExtendChapterDataArray(slot1_2.id, "TotalDrops", _.filter(slot3_2, function (slot0)
								return slot0.type ~= DROP_TYPE_STRATEGY
							end))
							slot0_1.viewComponent:emit(BaseUI.ON_WORLD_ACHIEVE, {
								items = slot3_2,
								title = slot4_2,
								closeOnCompleted = slot2_2,
								removeFunc = slot0
							})
						end,
						function (slot0_3)
							if slot0_2 == ChapterConst.OpBox and _.any(slot3_2, function (slot0)
								if slot0.type ~= DROP_TYPE_VITEM then
									return false
								end

								return slot0:getConfig("virtual_type") == 1
							end) then
								(function ()
									local slot0, slot1
									slot0 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_PUZZLA)

									if not slot0 then
										return
									end

									slot1 = pg.activity_event_picturepuzzle[slot0.id]

									if not slot1 then
										return
									end

									if #table.mergeArray(slot0.data1_list, slot0.data2_list, true) < #slot1.pickup_picturepuzzle + #slot1.drop_picturepuzzle then
										return
									end

									pg.NewStoryMgr.GetInstance():Play(slot0:getConfig("config_client").comStory, slot0_3)
								end)()
							end

							if _.any(slot3_2, function (slot0)
								if slot0.type ~= DROP_TYPE_STRATEGY then
									return false
								end

								return pg.strategy_data_template[slot0.id].type == ChapterConst.StgTypeConsume
							end) then
								slot0_1.viewComponent.levelStageView:popStageStrategy()
							end

							slot0_3()
						end
					}, slot5_1)
					coroutine.yield()
				end

				assert(slot1_2)

				if slot0_2 == ChapterConst.OpSkipBattle or slot0_2 == ChapterConst.OpPreClear then
					slot5 = slot0_1.viewComponent.levelStageView

					slot5:tryAutoAction(function ()
						if not slot0_1.viewComponent.levelStageView then
							return
						end

						slot0_1.viewComponent.levelStageView:tryAutoTrigger()
					end)
				elseif slot0_2 == ChapterConst.OpRetreat then
					slot5 = getProxy(ContextProxy):getContextByMediator(LevelMediator2)

					if slot5 then
						slot6 = {}
						slot7 = slot5:getContextByMediator(ChapterPreCombatMediator)

						if slot7 then
							table.insert(slot6, slot7)
						end

						_.each(slot6, function (slot0)
							slot0_1:sendNotification(GAME.REMOVE_LAYERS, {
								context = slot0
							})
						end)
					end

					if slot3_1.id then
						return
					end

					slot7 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_PROGRESSLOGIN)

					if slot7 and not slot7.autoActionForbidden and not slot7.achieved and slot7.data1 == 7 and slot1_2.id == 204 and slot1_2:isClear() then
						slot8 = pg.MsgboxMgr.GetInstance()

						slot8:ShowMsgBox({
							modal = true,
							hideNo = true,
							content = "有新的签到奖励可以领取，点击确定前往",
							onYes = function ()
								slot0_1:sendNotification(GAME.GO_SCENE, SCENE.ACTIVITY)
							end,
							onNo = function ()
								slot0_1:sendNotification(GAME.GO_SCENE, SCENE.ACTIVITY)
							end
						})

						return
					end

					slot0_1:OnExitChapter(slot1_2, slot3_1.win, slot3_1.extendData)
				elseif slot0_2 == ChapterConst.OpMove then
					seriesAsync({
						function (slot0)
							slot1_2 = slot0_1.contextData.chapterVO

							slot1_2.fleet:SetLine(slot3_1.fullpath[#slot3_1.fullpath])
							getProxy(ChapterProxy):updateChapter(slot1_2)
							slot0_1.viewComponent.grid:moveFleet(slot3_1.path, slot3_1.fullpath, slot3_1.oldLine, slot0)
						end,
						function (slot0)
							local slot1, slot2, slot3
							if not slot3_1.teleportPaths then
								slot0()

								return
							end

							slot1 = slot3_1.teleportPaths[1]
							slot2 = slot3_1.teleportPaths[2]

							if not slot1 or not slot2 then
								slot0()

								return
							end

							slot1_2 = slot0_1.contextData.chapterVO
							slot3 = slot1_2:getFleet(FleetType.Normal, slot1.row, slot1.column)

							if not slot3 then
								slot0()

								return
							end

							slot3.line = Clone(slot3_1.teleportPaths[2])

							getProxy(ChapterProxy):updateChapter(slot1_2)
							slot0_1:getViewComponent().grid:TeleportCellByPortalWithCameraMove(slot3, slot0_1:getViewComponent().grid:GetCellFleet(slot3.id), slot3_1.teleportPaths, slot0)
						end,
						function (slot0)
							slot0_1:playAIActions(slot3_1.aiActs, slot3_1.extraFlag, slot0)
						end
					}, function ()
						local slot0
						slot1_2 = slot0_1.contextData.chapterVO
						slot0 = slot1_2.fleet

						if _.any(slot0:getStrategies(), function (slot0)
							return slot0.id == ChapterConst.StrategyExchange and slot0.count > 0
						end) then
							slot0_1.viewComponent.levelStageView:popStageStrategy()
						end

						slot0_1.viewComponent.grid:updateQuadCells(ChapterConst.QuadStateNormal)
						slot0_1.viewComponent.levelStageView:updateAmbushRate(slot1_2.fleet.line, true)
						slot0_1.viewComponent.levelStageView:updateStageStrategy()
						slot0_1.viewComponent.levelStageView:updateFleetBuff()
						slot0_1.viewComponent.levelStageView:updateBombPanel()
						slot0_1.viewComponent.levelStageView:tryAutoTrigger()
					end)
				elseif slot0_2 == ChapterConst.OpAmbush then
					slot0_1.viewComponent.levelStageView:tryAutoTrigger()
				elseif slot0_2 == ChapterConst.OpBox then
					slot5 = slot0_1

					slot5:playAIActions(slot3_1.aiActs, slot3_1.extraFlag, function ()
						if not slot0_1.viewComponent.levelStageView then
							return
						end

						slot0_1.viewComponent.levelStageView:tryAutoTrigger()
					end)
				elseif slot0_2 == ChapterConst.OpStory then
					slot0_1.viewComponent.levelStageView:tryAutoTrigger()
				elseif slot0_2 == ChapterConst.OpSwitch then
					slot0_1.viewComponent.grid:adjustCameraFocus()
				elseif slot0_2 == ChapterConst.OpEnemyRound then
					slot5 = slot0_1

					slot5:playAIActions(slot3_1.aiActs, slot3_1.extraFlag, function ()
						local slot0
						slot0 = slot0_1.viewComponent.levelStageView

						slot0:updateBombPanel(true)

						slot0 = slot1_2.fleet

						if _.any(slot0:getStrategies(), function (slot0)
							return slot0.id == ChapterConst.StrategyExchange and slot0.count > 0
						end) then
							slot0_1.viewComponent.levelStageView:updateStageStrategy()
							slot0_1.viewComponent.levelStageView:popStageStrategy()
						end

						slot0_1.viewComponent.levelStageView:tryAutoTrigger()
						slot0_1.viewComponent:updatePoisonAreaTip()
					end)
				elseif slot0_2 == ChapterConst.OpSubState then
					slot0_1:saveSubState(slot1_2.subAutoAttack)
					slot0_1.viewComponent.grid:OnChangeSubAutoAttack()
				elseif slot0_2 == ChapterConst.OpStrategy then
					if slot3_1.arg1 == ChapterConst.StrategyExchange then
						for slot10, slot11 in ipairs(slot1_2.fleet:findSkills(FleetSkill.TypeStrategy)) do
							if slot11:GetType() == FleetSkill.TypeStrategy and slot11:GetArgs()[1] == ChapterConst.StrategyExchange then
								slot0_1.viewComponent:doPlayCommander(slot1_2.fleet:findCommanderBySkillId(slot11.id))

								break
							end
						end
					end

					slot6 = slot0_1

					slot6:playAIActions(slot3_1.aiActs, slot3_1.extraFlag, function ()
						slot0_1.viewComponent.grid:updateQuadCells(ChapterConst.QuadStateNormal)
					end)
				elseif slot0_2 == ChapterConst.OpSupply then
					slot0_1.viewComponent.levelStageView:tryAutoTrigger()
				elseif slot0_2 == ChapterConst.OpBarrier then
					slot0_1.viewComponent.levelStageView:tryAutoTrigger()
				elseif slot0_2 == ChapterConst.OpSubTeleport then
					seriesAsync({
						function (slot0_3)
							local slot1, slot4, slot7, slot8, slot9
							slot1 = _.detect(slot1_2.fleets, function (slot0)
								return slot0.id == slot3_1.id
							end)
							slot1.line = {
								row = slot3_1.arg1,
								column = slot3_1.arg2
							}
							slot1.startPos = {
								row = slot3_1.arg1,
								column = slot3_1.arg2
							}
							slot4 = slot1_2
							slot7 = getProxy(PlayerProxy)
							slot8 = slot7:getData()

							slot8:consume({
								oil = math.ceil(pg.strategy_data_template[ChapterConst.StrategySubTeleport].arg[2] * #slot1:getShips(false) * slot4:findPath(nil, slot3_1.fullpath[1], slot3_1.fullpath[#slot3_1.fullpath]) - 1e-05)
							})

							slot9 = slot0_1.viewComponent

							slot9:updateRes(slot8)
							slot7:updatePlayer(slot8)

							slot9 = slot0_1.viewComponent.grid

							slot9:moveSub(table.indexof(slot1_2.fleets, slot1), slot3_1.fullpath, nil, function ()
								getProxy(ChapterProxy):updateChapter(slot1_2, bit.bor(ChapterConst.DirtyFleet, ChapterConst.DirtyAttachment, ChapterConst.DirtyChampionPosition))

								slot1_2 = slot0_1.contextData.chapterVO

								slot0_3()
							end)
						end,
						function (slot0_3)
							local slot2, slot3, slot4, slot5
							if not slot3_1.teleportPaths then
								slot0_3()

								return
							end

							slot2 = slot3_1.teleportPaths[2]

							if not slot3_1.teleportPaths[1] or not slot2 then
								slot0_3()

								return
							end

							slot3 = _.detect(slot1_2.fleets, function (slot0)
								return slot0.id == slot3_1.id
							end)
							slot3.startPos = Clone(slot3_1.teleportPaths[2])
							slot3.line = Clone(slot3_1.teleportPaths[2])
							slot4 = slot0_1
							slot4 = slot4:getViewComponent().grid
							slot5 = slot0_1
							slot5 = slot5:getViewComponent().grid

							slot5:TeleportFleetByPortal(slot4:GetCellFleet(slot3.id), slot3_1.teleportPaths, function ()
								getProxy(ChapterProxy):updateChapter(slot1_2, bit.bor(ChapterConst.DirtyFleet, ChapterConst.DirtyAttachment, ChapterConst.DirtyChampionPosition))

								slot1_2 = slot0_1.contextData.chapterVO

								slot0_3()
							end)
						end,
						function (slot0)
							slot0_1.viewComponent.levelStageView:SwitchBottomStagePanel(false)
							slot0_1.viewComponent.grid:TurnOffSubTeleport()
							slot0_1.viewComponent.grid:updateQuadCells(ChapterConst.QuadStateNormal)
						end
					})
				end
			end)

			slot5_1()

			return
		end

		if slot2 == ChapterProxy.CHAPTER_TIMESUP then
			slot0_1:onTimeUp()
		elseif slot2 == GAME.EVENT_LIST_UPDATE then
			slot4 = slot0_1.viewComponent

			slot4:addbubbleMsgBox(function (slot0)
				slot0_1:OnEventUpdate(slot0)
			end)
		elseif slot2 == GAME.VOTE_BOOK_BE_UPDATED_DONE then
			slot4 = slot0_1.viewComponent

			slot4:addbubbleMsgBox(function (slot0)
				slot0_1:NoticeVoteBook(slot0)
			end)
		elseif slot2 == DailyLevelProxy.ELITE_QUOTA_UPDATE then
			slot0_1.viewComponent:setEliteQuota(getProxy(DailyLevelProxy).eliteCount, pg.gameset.elite_quota.key_value)
		elseif slot2 == ActivityProxy.ACTIVITY_OPERATION_DONE then
			slot0_1.viewComponent.mapBuilder:UpdateMapItems()
		elseif slot2 == ActivityProxy.ACTIVITY_UPDATED then
			if slot3_1 and slot0_1.viewComponent.ptActivity and slot3_1.id == slot0_1.viewComponent.ptActivity.id then
				slot0_1.viewComponent:updatePtActivity(slot3_1)
			end
		elseif slot2 == GAME.GET_REMASTER_TICKETS_DONE then
			slot4 = slot0_1.viewComponent

			slot4:emit(BaseUI.ON_ACHIEVE, slot3_1, function ()
				slot0_1.viewComponent:updateRemasterTicket()
			end)
		else
			slot4 = GAME.ACTIVITY_PERMANENT_START_DONE

			if slot2 == slot4 then
				slot4 = slot3_1 and slot3_1.id

				if slot4 ~= slot0_1.bossRushRemasterActivityId then
					return
				end

				if not getProxy(ActivityPermanentProxy):IsActivityIdByType(slot4, ActivityPermanentProxy.TYPE_REMASTER_ACTIVITY) then
					return
				end

				slot0_1.bossRushRemasterActivityId = nil

				slot0_1:sendNotification(GAME.GO_SCENE, SCENE.BOSSRUSH_REMASTER, {
					id = slot4
				})
			elseif slot2 == CommanderProxy.PREFAB_FLEET_UPDATE then
				slot0_1.viewComponent:setCommanderPrefabs(getProxy(CommanderProxy):getPrefabFleet())
				slot0_1.viewComponent:updateCommanderPrefab()
			elseif slot2 == GAME.COOMMANDER_EQUIP_TO_FLEET_DONE then
				slot0_1.viewComponent:updateFleet(getProxy(FleetProxy):GetRegularFleets())
				slot0_1.viewComponent:RefreshFleetSelectView()
			elseif slot2 == GAME.SUBMIT_TASK_DONE then
				if slot0_1.contextData.map and slot0_1.contextData.map:isSkirmish() then
					slot0_1.viewComponent.mapBuilder:UpdateMapItems()
				end

				slot4 = slot0_1.viewComponent

				slot4:emit(BaseUI.ON_ACHIEVE, slot3_1, function ()
					if slot0_1.contextData.map and slot0_1.contextData.map:isSkirmish() and slot0_1.contextData.TaskToSubmit then
						slot0_1.contextData.TaskToSubmit = nil

						slot0_1:sendNotification(GAME.SUBMIT_TASK, slot0_1.contextData.TaskToSubmit)
					end

					slot0_1.viewComponent.mapBuilder:OnSubmitTaskDone()
				end)
			elseif slot2 == GAME.SUBMIT_ACTIVITY_TASK_DONE then
				slot4 = slot0_1.viewComponent

				slot4:emit(BaseUI.ON_ACHIEVE, slot3_1.awards, function ()
					slot0_1.viewComponent.mapBuilder:OnSubmitTaskDone()
				end)
			elseif slot2 == BagProxy.ITEM_UPDATED then
				slot0_1.viewComponent:setSpecialOperationTickets(getProxy(BagProxy):getItemsByType(Item.SPECIAL_OPERATION_TICKET))
			elseif slot2 == ChapterProxy.CHAPTER_AUTO_FIGHT_FLAG_UPDATED then
				if not slot0_1:getViewComponent().levelStageView then
					return
				end

				slot0_1:getViewComponent().levelStageView:ActionInvoke("UpdateAutoFightMark")
			elseif slot2 == ChapterProxy.CHAPTER_SKIP_PRECOMBAT_UPDATED then
				if not slot0_1:getViewComponent().levelStageView then
					return
				end

				slot0_1:getViewComponent().levelStageView:ActionInvoke("UpdateSkipPreCombatMark")
			elseif slot2 == ChapterProxy.CHAPTER_REMASTER_INFO_UPDATED or slot2 == GAME.CHAPTER_REMASTER_INFO_REQUEST_DONE then
				slot0_1.viewComponent:updateRemasterInfo()
				slot0_1.viewComponent:updateRemasterBtnTip()
			elseif slot2 == GAME.CHAPTER_REMASTER_AWARD_RECEIVE_DONE then
				slot0_1.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3_1)
			elseif slot2 == GAME.STORY_UPDATE_DONE then
				slot0_1.cachedStoryAwards = slot3_1
			elseif slot2 == GAME.STORY_END then
				if slot0_1.cachedStoryAwards then
					slot0_1.viewComponent:emit(BaseUI.ON_ACHIEVE, slot0_1.cachedStoryAwards.awards)

					slot0_1.cachedStoryAwards = nil
				end
			elseif slot2 == LevelUIConst.CONTINUOUS_OPERATION then
				slot0_1.viewComponent:emit(LevelUIConst.CONTINUOUS_OPERATION, slot3_1)
			elseif slot2 == GAME.TRACKING_ERROR then
				if slot0_1.waitingTracking then
					slot0_1:DisplayContinuousOperationResult(slot3_1.chapter, getProxy(ChapterProxy):PopContinuousData(SYSTEM_SCENARIO))
				end

				slot0_1.waitingTracking = nil
			elseif slot2 == slot0_0.ON_SPITEM_CHANGED then
				slot0_1.viewComponent:emit(slot0_0.ON_SPITEM_CHANGED, slot3_1)
			elseif slot2 == GAME.START_CHAPTER_AUTO_DONE then
				slot0_1.viewComponent:OnStartChapterAuto(slot3_1)
				slot0_1.viewComponent.mapBuilder:UpdateChapterTF(slot3_1.id)

				if slot3_1.isRemaster then
					slot0_1.viewComponent:updateRemasterTicket()
				end
			elseif slot2 == GAME.END_CHAPTER_AUTO_DONE then
				slot0_1.viewComponent:OnEndChapterAuto(slot3_1)
				slot0_1.viewComponent:HideChapterAutoDetailPanel(slot3_1)
				slot0_1.viewComponent.mapBuilder:UpdateChapterTF(slot3_1.id)

				if slot3_1.isRemaster then
					slot0_1.viewComponent:updateRemasterTicket()
				end

				slot0_1:addSubLayers(Context.New({
					viewComponent = ChapterAutoTotalRewardLayer,
					mediator = ChapterAutoTotalRewardMediator,
					data = {
						rewards = slot3_1.awards,
						totalTimes = slot3_1.allCnt,
						finishTimes = slot3_1.finishCnt,
						proficiency = slot3_1.proficiency
					}
				}), true)
			elseif slot2 == GAME.ADD_CHAPTER_AUTO_TIME_DONE then
				slot0_1.viewComponent:OnAddChapterAutoTimeDone(slot3_1)
			elseif slot2 == ChapterAutoProxy.FINISH_UPDATE then
				slot0_1.viewComponent.mapBuilder:UpdateMapItems()
			end
		end
	end
end

slot0_0.OnExitChapter = function(slot0_1, slot1_1, slot2_1, slot3_1)
	assert(slot1_1)
	seriesAsync({
		function (slot0)
			if not slot0_1.contextData.chapterVO then
				return slot0()
			end

			slot0_1.viewComponent:switchToMap(slot0)
		end,
		function (slot0_2)
			local slot1
			slot1 = slot0_1.viewComponent

			slot1:addbubbleMsgBox(function ()
				slot0_1.viewComponent:CleanBubbleMsgbox()
				slot0_2()
			end)
		end,
		function (slot0)
			local slot1
			if not slot2_1 then
				return slot0()
			end

			slot1 = getProxy(PlayerProxy):getData()

			if slot1_1.id == 103 and not slot1:GetCommonFlag(BATTLE_AUTO_ENABLED) then
				slot0_1.viewComponent:HandleShowMsgBox({
					modal = true,
					hideNo = true,
					content = i18n("battle_autobot_unlock"),
					onYes = slot0,
					onNo = slot0
				})
				slot0_1.viewComponent:emit(LevelMediator2.NOTICE_AUTOBOT_ENABLED, {})

				return
			end

			slot0()
		end,
		function (slot0)
			local slot3, slot4, slot5, slot6, slot7, slot8, slot10, slot11, slot12, slot13, slot14
			if not slot2_1 then
				return slot0()
			end

			if getProxy(ChapterProxy):getMapById(slot1_1:getConfig("map")):isSkirmish() then
				local slot2_2
				slot2_2 = slot1_1.id
				slot3 = getProxy(SkirmishProxy)
				slot4 = slot3:getRawData()
				slot5 = _.detect(slot4, function (slot0)
					return tonumber(slot0:getConfig("event")) == slot2_2
				end)

				if not slot5 then
					slot0()

					return
				end

				slot6 = getProxy(TaskProxy)
				slot7 = slot5:getConfig("task_id")
				slot8 = slot6:getTaskVO(slot7)

				if slot8 and slot8:getTaskStatus() == 1 then
					slot0_1:sendNotification(GAME.SUBMIT_TASK, slot7)

					if slot5 == slot4[#slot4] then
						slot10 = ActivityConst.ACTIVITY_ID_US_SKIRMISH_RE
						slot11 = getProxy(ActivityProxy):getActivityById(slot10)

						assert(slot11, "Missing Skirmish Activity " .. (slot10 or "NIL"))

						slot12 = slot11:getConfig("config_data")
						slot13 = slot12[#slot12][2]
						slot14 = slot6:getTaskVO(slot13)

						if slot14 and slot14:getTaskStatus() < 2 then
							slot0_1.contextData.TaskToSubmit = slot13
						end
					end
				end
			end

			slot0()
		end,
		function (slot0)
			local slot2, slot3, slot4, slot5
			if not slot2_1 then
				return slot0()
			end

			slot2 = getProxy(ChapterProxy):getMapById(slot1_1:getConfig("map"))

			if slot2:isRemaster() then
				slot3 = slot2:getRemaster()
				slot4 = pg.re_map_template[slot3]
				slot5 = Map.GetRearChaptersOfRemaster(slot3)

				assert(slot5)

				if _.any(slot5, function (slot0)
					return slot0 == slot1_1.id
				end) and BossRushChapterRemasterHelper.UnlockMemoryGroupStoriesAndShowMsgBox(slot4.memory_group, slot0) then
					return
				end
			end

			slot0()
		end,
		function (slot0)
			local slot1, slot2, slot3, slot4, slot5, slot6, slot7
			if slot0_1.contextData.map and not slot0_1.contextData.map:isUnlock() then
				slot0_1.viewComponent:emit(slot0_0.ON_SWITCH_NORMAL_MAP)

				return
			end

			if not slot3_1 then
				return slot0()
			end

			slot1 = slot3_1
			slot1 = slot1 and slot3_1.AutoFightFlag
			slot2 = {}

			if slot3_1 and slot3_1.ResultDrops then
				for slot6, slot7 in ipairs(slot3_1.ResultDrops) do
					slot2 = table.mergeArray(slot2, slot7)
				end
			end

			slot3 = {}

			if slot3_1 and slot3_1.TotalDrops then
				for slot7, slot8 in ipairs(slot3_1.TotalDrops) do
					slot3 = table.mergeArray(slot3, slot8)
				end
			end

			DropResultIntegration(slot3)

			slot4 = getProxy(ChapterProxy):GetContinuousData(SYSTEM_SCENARIO)

			if slot4 then
				slot4:MergeDrops(slot3, slot2)
				slot4:MergeEvents(slot3_1.ListEventNotify, slot3_1.ListGuildEventNotify, slot3_1.ListGuildEventAutoReceiveNotify)

				if slot2_1 then
					slot4:ConsumeBattleTime()
				end

				if slot4:IsActive() and slot4:GetRestBattleTime() > 0 then
					slot0_1.waitingTracking = true

					slot0_1.viewComponent:emit(slot0_0.ON_RETRACKING, slot1_1, slot1)

					return
				end

				getProxy(ChapterProxy):PopContinuousData(SYSTEM_SCENARIO)
				slot0_1:DisplayContinuousOperationResult(slot1_1, slot4)
				slot0()

				return
			end

			slot5 = slot1 ~= nil

			if not slot5 and not slot3_1.ResultDrops then
				return slot0()
			end

			slot6, slot7 = nil

			if slot5 then
				slot6 = i18n("autofight_rewards")
				slot7 = i18n("total_rewards_subtitle")
			else
				slot6 = i18n("settle_rewards_title")
				slot7 = i18n("settle_rewards_subtitle")
			end

			slot0_1:addSubLayers(Context.New({
				viewComponent = LevelStageTotalRewardPanel,
				mediator = LevelStageTotalRewardPanelMediator,
				data = {
					title = slot6,
					subTitle = slot7,
					chapter = slot1_1,
					onClose = slot0,
					rewards = slot3,
					resultRewards = slot2,
					events = slot3_1.ListEventNotify,
					guildTasks = slot3_1.ListGuildEventNotify,
					guildAutoReceives = slot3_1.ListGuildEventAutoReceiveNotify,
					isAutoFight = slot1
				}
			}), true)
		end,
		function (slot0)
			if Map.autoNextPage then
				Map.autoNextPage = nil

				triggerButton(slot0_1.viewComponent.btnNext)
			end

			if slot2_1 then
				slot0_1.viewComponent:RefreshMapBG()
			end

			slot0_1:TryPlaySubGuide()
		end
	})
end

slot0_0.DisplayContinuousWindow = function(slot0, slot1, slot2, slot3, slot4_1)
	local slot11, slot12, slot15, slot5_1, slot7_1, slot8_1, slot9_1
	slot5_1 = slot1:getConfig("oil")

	if slot1:IsSupportSubmarineStage() and #slot1:getSupportFleet() > 0 then
		slot5_1 = slot5_1 + getGameset("submarine_support_oil_consume")[1]
	end

	slot7_1 = 0
	slot8_1 = 0

	if slot1:getPlayType() == ChapterConst.TypeMultiStageBoss then
		slot9_1 = pg.chapter_model_multistageboss[slot1.id]
		slot7_1 = _.reduce(slot9_1.boss_refresh, 0, function (slot0, slot1)
			return slot0 + slot1
		end)
		slot8_1 = #slot9_1.boss_refresh
	else
		slot8_1 = 1
		slot7_1 = slot1:getConfig("boss_refresh")
	end

	slot9_1 = slot1:getConfig("use_oil_limit")

	table.Foreach(slot2, function (slot0, slot1)
		local slot2, slot3, slot4, slot5, slot6, slot7
		slot2 = slot4_1[slot0]

		if slot2 == ChapterFleet.DUTY_IDLE then
			return
		end

		slot3 = slot1:GetCostSum().oil

		if slot2 == ChapterFleet.DUTY_KILLALL then
			slot4 = slot9_1[1]
			slot4 = slot4 or 0
			slot5 = slot3

			if slot4 > 0 then
				slot5 = math.min(slot5, slot4)
			end

			slot6 = slot9_1[2]
			slot6 = slot6 or 0
			slot7 = slot3

			if slot6 > 0 then
				slot7 = math.min(slot7, slot6)
			end

			slot5_1 = slot5_1 + slot5 * slot7_1 + slot7 * slot8_1
		elseif slot2 == ChapterFleet.DUTY_CLEANPATH then
			slot4 = slot9_1[1]
			slot4 = slot4 or 0
			slot5 = slot3

			if slot4 > 0 then
				slot5 = math.min(slot5, slot4)
			end

			slot5_1 = slot5_1 + slot5 * slot7_1
		elseif slot2 == ChapterFleet.DUTY_KILLBOSS then
			slot4 = slot9_1[2]
			slot4 = slot4 or 0
			slot5 = slot3

			if slot4 > 0 then
				slot5 = math.min(slot5, slot4)
			end

			slot5_1 = slot5_1 + slot5 * slot8_1
		end
	end)

	slot11 = slot1
	slot12 = slot1:GetSpItems()
	slot15 = slot1:GetRestDailyBonus()

	slot0:addSubLayers(Context.New({
		mediator = LevelContinuousOperationWindowMediator,
		viewComponent = LevelContinuousOperationWindow,
		data = {
			maxCount = slot1.GetMaxBattleCount(slot11),
			oilCost = slot5_1,
			chapter = slot1,
			extraRate = {
				rate = 2,
				enabled = slot3 and slot3 > 0,
				extraCount = slot12[1] and slot12[1].count or 0,
				spItemId = slot12[1] and slot12[1].id or 0,
				freeBonus = slot15
			}
		}
	}))
end

slot0_0.DisplayContinuousOperationResult = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = i18n("autofight_rewards")
	slot4 = i18n("total_rewards_subtitle")

	slot0:addSubLayers(Context.New({
		viewComponent = LevelContinuousOperationTotalRewardPanel,
		mediator = LevelStageTotalRewardPanelMediator,
		data = {
			title = slot3,
			subTitle = slot4,
			chapter = slot1,
			rewards = slot2:GetDrops(),
			resultRewards = slot2:GetSettlementDrops(),
			continuousData = slot2,
			events = slot2:GetEvents(1),
			guildTasks = slot2:GetEvents(2),
			guildAutoReceives = slot2:GetEvents(3)
		}
	}), true)
end

slot0_0.OnEventUpdate = function(slot0, slot1)
	local slot2, slot4, slot5, slot7
	slot2 = getProxy(EventProxy)

	slot0.viewComponent:updateEvent(slot2)

	if pg.SystemOpenMgr.GetInstance():isOpenSystem(slot0.player.level, "EventMediator") and slot2.eventForMsg then
		slot4 = slot2.eventForMsg.id
		slot4 = slot4 or 0
		slot5 = getProxy(ChapterProxy):getActiveChapter(true)

		if slot5 and slot5:IsAutoFight() then
			getProxy(ChapterProxy):AddExtendChapterDataArray(slot5.id, "ListEventNotify", slot4)
			existCall(slot1)
		else
			slot7 = pg.MsgboxMgr.GetInstance()

			slot7:ShowMsgBox({
				modal = false,
				hideNo = true,
				content = i18n("event_special_update", pg.collection_template[slot4] and pg.collection_template[slot4].title or ""),
				onYes = slot1,
				onNo = slot1
			})
		end

		slot2.eventForMsg = nil
	else
		existCall(slot1)
	end
end

slot0_0.onTimeUp = function(slot0_1)
	local slot2, slot3, slot4
	slot2 = getProxy(ChapterProxy):getActiveChapter()

	if slot2 and not slot2:inWartime() then
		slot3 = function()
			slot0_1:sendNotification(GAME.CHAPTER_OP, {
				type = ChapterConst.OpRetreat
			})
		end

		if slot0_1.contextData.chapterVO then
			slot4 = pg.MsgboxMgr.GetInstance()

			slot4:ShowMsgBox({
				modal = true,
				hideNo = true,
				content = i18n("battle_preCombatMediator_timeout"),
				onYes = slot3,
				onNo = slot3
			})
		else
			slot3()
			pg.TipsMgr.GetInstance():ShowTips(i18n("levelScene_chapter_timeout"))
		end
	end
end

slot0_0.getDockCallbackFuncs = function(slot0, slot1_1, slot2_1, slot3_1, slot4_1)
	local slot5_1
	slot5_1 = getProxy(ChapterProxy)

	return function (slot0, slot1)
		local slot2, slot3
		slot2, slot3 = ShipStatus.ShipStatusCheck("inElite", slot0, slot1, {
			inElite = slot3_1:getConfig("formation")
		})

		if not slot2 then
			return slot2, slot3
		end

		for slot7, slot8 in pairs(slot1_1) do
			if slot0:isSameKind(slot7) then
				return false, i18n("ship_formationMediator_changeNameError_sameShip")
			end
		end

		return true
	end, function (slot0, slot1, slot2)
		slot1()
	end, function (slot0)
		local slot1, slot2
		slot1 = slot3_1:getEliteFleetList()[slot4_1]

		if slot2_1 then
			slot2 = table.indexof(slot1, slot2_1.id)

			assert(slot2)

			if slot0[1] then
				slot1[slot2] = slot0[1]
			else
				table.remove(slot1, slot2)
			end
		else
			table.insert(slot1, slot0[1])
		end

		slot3_1:setEliteFleetByIndex(slot4_1, {
			{
				TeamType.FormShips,
				slot1
			}
		})
		slot5_1:updateChapter(slot3_1)
		slot5_1:duplicateEliteFleet(slot3_1)
	end
end

slot0_0.getSupportDockCallbackFuncs = function(slot0, slot1_1, slot2_1, slot3_1)
	local slot4_1
	slot4_1 = getProxy(ChapterProxy)

	return function (slot0, slot1)
		local slot2, slot3
		slot2, slot3 = ShipStatus.ShipStatusCheck("inSupport", slot0, slot1)

		if not slot2 then
			return slot2, slot3
		end

		for slot7, slot8 in pairs(slot1_1) do
			if slot0:isSameKind(slot7) then
				return false, i18n("ship_formationMediator_changeNameError_sameShip")
			end
		end

		return true
	end, function (slot0, slot1, slot2)
		slot1()
	end, function (slot0)
		local slot1, slot2
		slot1 = slot3_1:getSupportFleet()

		if slot2_1 then
			slot2 = table.indexof(slot1, slot2_1.id)

			assert(slot2)

			if slot0[1] then
				slot1[slot2] = slot0[1]
			else
				table.remove(slot1, slot2)
			end
		else
			table.insert(slot1, slot0[1])
		end

		slot3_1:setEliteFleetByIndex(4, {
			{
				TeamType.FormShips,
				slot1
			}
		})
		slot4_1:updateChapter(slot3_1)
		slot4_1:duplicateEliteFleet(slot3_1)
	end
end

slot0_0.playAIActions = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4_1, slot5_1, slot6_1
	if not slot0_1.viewComponent.grid then
		slot3_1()

		return
	end

	slot4_1 = getProxy(ChapterProxy)
	slot5_1 = nil

	slot6_1 = function()
		local slot0, slot1
		if slot5_1 and coroutine.status(slot5_1) == "suspended" then
			slot0, slot1 = coroutine.resume(slot5_1)

			assert(slot0, debug.traceback(slot5_1, slot1))

			if not slot0 then
				slot0_1.viewComponent:unfrozen(-1)
				slot0_1:sendNotification(GAME.CHAPTER_OP, {
					type = ChapterConst.OpRequest
				})
			end
		end
	end

	slot5_1 = coroutine.create(function ()
		local slot8, slot9, slot0_2, slot1_2, slot2_2
		slot0_1.viewComponent:frozen()

		slot0_2 = {}
		slot1_2 = slot2_1
		slot1_2 = slot1_2 or 0

		for slot5, slot6_2 in ipairs(slot1_1) do
			local slot7_2
			slot7_2 = slot0_1.contextData.chapterVO
			slot8, slot9 = slot6_2:applyTo(slot7_2, true)

			assert(slot8, slot9)
			slot6_2:PlayAIAction(slot0_1.contextData.chapterVO, slot0_1, function ()
				local slot0, slot1, slot2, slot5
				slot0, slot1, slot2 = slot6_2:applyTo(slot7_2, false)

				if slot0 then
					slot5 = slot7_2

					slot4_1:updateChapter(slot5, slot1)

					slot1_2 = bit.bor(slot1_2, slot2 or 0)
				end

				onNextTick(slot6_1)
			end)
			coroutine.yield()

			if isa(slot6_2, FleetAIAction) and slot6_2.actType == ChapterConst.ActType_Poison and slot7_2:existFleet(FleetType.Normal, slot6_2.line.row, slot6_2.line.column) then
				table.insert(slot0_2, slot7_2:getFleetIndex(FleetType.Normal, slot6_2.line.row, slot6_2.line.column))
			end
		end

		slot2_2 = bit.band(slot1_2, ChapterConst.DirtyAutoAction)
		slot1_2 = bit.band(slot1_2, bit.bnot(ChapterConst.DirtyAutoAction))

		if slot1_2 ~= 0 then
			slot4_1:updateChapter(slot0_1.contextData.chapterVO, slot1_2)
		end

		seriesAsync({
			function (slot0)
				if slot2_2 ~= 0 then
					slot0_1.viewComponent.levelStageView:tryAutoAction(slot0)
				else
					slot0()
				end
			end,
			function (slot0)
				table.ParallelIpairsAsync(slot0_2, function (slot0, slot1, slot2)
					slot0_1.viewComponent.grid:showFleetPoisonDamage(slot1, slot2)
				end, slot0)
			end,
			function (slot0)
				slot3_1()
				slot0_1.viewComponent:unfrozen()
			end
		})
	end)

	slot6_1()
end

slot0_0.saveSubState = function(slot0, slot1)
	PlayerPrefs.SetInt("chapter_submarine_ai_type_" .. getProxy(PlayerProxy):getRawData().id, slot1 + 1)
	PlayerPrefs.Save()
end

slot0_0.loadSubState = function(slot0, slot1)
	local slot3
	slot3 = math.clamp(PlayerPrefs.GetInt("chapter_submarine_ai_type_" .. getProxy(PlayerProxy):getRawData().id, 1) - 1, 0, 1)

	if slot3 ~= slot1 then
		slot0.viewComponent:emit(LevelMediator2.ON_OP, {
			type = ChapterConst.OpSubState,
			arg1 = slot3
		})
	end
end

slot0_0.remove = function(slot0)
	slot0:removeSubLayers(LevelContinuousOperationWindowMediator)
	slot0_0.super.remove(slot0)
end

return slot0_0

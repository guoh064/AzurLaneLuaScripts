local slot0_0, slot1_0
slot0_0 = class("ActivityBossMediatorTemplate", import("view.base.ContextMediator"))
slot0_0.ON_SUBMIT_TASK = "ActivityBossMediatorTemplate ON_SUBMIT_TASK"
slot0_0.ON_RANK = "ActivityBossMediatorTemplate ON_RANK"
slot0_0.ON_PRECOMBAT = "ActivityBossMediatorTemplate ON_PRECOMBAT"
slot0_0.ON_EX_PRECOMBAT = "ActivityBossMediatorTemplate ON_EX_PRECOMBAT"
slot0_0.ON_SP_PRECOMBAT = "ActivityBossMediatorTemplate ON_SP_PRECOMBAT"
slot0_0.ON_COMMIT_FLEET = "ActivityBossMediatorTemplate ON_COMMIT_FLEET"
slot0_0.ON_FLEET_RECOMMEND = "ActivityBossMediatorTemplate ON_FLEET_RECOMMEND"
slot0_0.ON_FLEET_CLEAR = "ActivityBossMediatorTemplate ON_FLEET_CLEAR"
slot0_0.ON_OPEN_DOCK = "ActivityBossMediatorTemplate ON_OPEN_DOCK"
slot0_0.ON_FLEET_SHIPINFO = "ActivityBossMediatorTemplate ON_FLEET_SHIPINFO"
slot0_0.ON_SELECT_COMMANDER = "ActivityBossMediatorTemplate ON_SELECT_COMMANDER"
slot0_0.ON_PERFORM_COMBAT = "ActivityBossMediatorTemplate ON_PERFORM_COMBAT"
slot0_0.ONEN_BUFF_SELECT = "ActivityBossMediatorTemplate ONEN_BUFF_SELECT"
slot0_0.COMMANDER_FORMATION_OP = "ActivityBossMediatorTemplate COMMANDER_FORMATION_OP"
slot0_0.ON_COMMANDER_SKILL = "ActivityBossMediatorTemplate ON_COMMANDER_SKILL"
slot1_0 = {
	"word_easy",
	"word_normal_junhe",
	"word_hard"
}

slot0_0.GetPairedFleetIndex = function(slot0)
	if slot0 < Fleet.SUBMARINE_FLEET_ID then
		return slot0 + 10
	else
		return slot0 - 10
	end
end

slot0_0.register = function(slot0)
	local slot1, slot2, slot4, slot7, slot8, slot9, slot10, slot11
	slot0.contextData.mediatorClass = slot0.class
	slot0.activityProxy = getProxy(ActivityProxy)
	slot0.timeMgr = pg.TimeMgr.GetInstance()
	slot1 = slot0.activityProxy:getActivityByType(ActivityConst.ACTIVITY_TYPE_BOSS_BATTLE_MARK_2)

	if not slot1 then
		return
	end

	slot0:BindEvent()

	slot2 = getProxy(FleetProxy)
	slot4 = slot0

	slot0.UpdateActivityData(slot4, slot1)

	slot0.contextData.activityID = slot1 and slot1.id
	slot3 = slot1:GetBossConfig()
	slot0.contextData.TicketID = slot3:GetTicketID()
	slot0.contextData.exStageID = slot3:GetEXStageID()
	slot0.contextData.normalStageIDs = slot3:GetNormalStageIDs()
	slot0.contextData.ticketInitPools = slot3:GetInitTicketPools()
	slot0.contextData.useOilLimit = slot3:GetOilLimits()
	slot0.contextData.DisplayItems = slot3:GetMilestoneRewards()
	slot0.contextData.spStageID = slot3:GetSPStageID()

	slot0:RequestAndUpdateView()

	slot0.contextData.actFleets = slot2:getActivityFleets()[slot1.id]
	slot6 = slot1:GetBindPtActID()
	slot0.contextData.ptActId = slot6
	slot7 = slot0.activityProxy:getActivityById(slot6)

	if slot7 then
		slot0.contextData.ptData = ActivityBossPtData.New(slot7)
	else
		errorMsg("没有找到当期BossPT活动 activity_event_pt link_id 未找到id: " .. slot1.id)
	end

	slot8 = slot0.activityProxy:getActivityByType(ActivityConst.ACTIVITY_TYPE_BOSS_RANK)

	if slot8 and not slot8:isEnd() then
		slot9 = getProxy(BillboardProxy)
		slot10 = PowerRank.TYPE_ACT_BOSS_BATTLE
		slot11 = slot8.id

		if slot9:canFetch(slot10, slot11) then
			slot0:sendNotification(GAME.GET_POWERRANK, {
				type = slot10,
				activityId = slot11
			})
		else
			slot0:UpdateRankData(slot9:getRankList(slot10, slot11))
		end
	end

	slot0.viewComponent:setCommanderPrefabs(getProxy(CommanderProxy):getPrefabFleet())
	pg.GuildMsgBoxMgr.GetInstance():NotificationForBattle()
end

slot0_0.BindEvent = function(slot0_1)
	local slot1_1, slot2_1
	slot1_1 = getProxy(FleetProxy)
	slot2_1 = slot0_1.activityProxy
	slot2_1 = slot2_1:getActivityByType(ActivityConst.ACTIVITY_TYPE_BOSS_BATTLE_MARK_2)

	assert(slot2_1)
	slot0_1:bind(slot0_0.ON_RANK, function (slot0)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.BILLBOARD, {
			index = PowerRank.TYPE_ACT_BOSS_BATTLE
		})
	end)
	slot0_1:bind(ActivityMediator.EVENT_PT_OPERATION, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ACT_NEW_PT, slot1)
	end)
	slot0_1:bind(slot0_0.ON_SUBMIT_TASK, function (slot0, slot1)
		slot0_1:sendNotification(GAME.SUBMIT_TASK, slot1)
	end)
	slot0_1:bind(slot0_0.ON_PRECOMBAT, function (slot0, slot1_2)
		local slot2, slot3, slot5, slot7, slot4_2, slot6_2
		slot2 = slot1_1:getActivityFleets()[slot2_1.id]

		if not slot2 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("elite_disable_no_fleet"))

			return
		end

		slot2[slot1_2]:RemoveUnusedItems()

		if slot2[slot1_2]:isLegalToFight() ~= true then
			pg.TipsMgr.GetInstance():ShowTips(i18n("elite_disable_formation_unsatisfied"))

			return
		end

		slot3 = slot2[slot1_2 + 10]

		slot3:RemoveUnusedItems()

		slot3 = {
			slot2[slot1_2],
			slot2[slot1_2 + 10]
		}
		slot4_2 = slot2_1.id

		if _.any(slot3, function (slot0)
			local slot1, slot2
			slot1, slot2 = slot0:HaveShipsInEvent()

			if slot1 then
				pg.TipsMgr.GetInstance():ShowTips(slot2)

				return true
			end

			return _.any(slot0:getShipIds(), function (slot0)
				local slot1, slot2, slot3
				slot1 = getProxy(BayProxy):RawGetShipById(slot0)

				if not slot1 then
					return
				end

				slot2, slot3 = ShipStatus.ShipStatusCheck("inActivity", slot1, nil, {
					inActivity = slot4_2
				})

				if not slot2 then
					pg.TipsMgr.GetInstance():ShowTips(slot3)

					return true
				end
			end)
		end) then
			return
		end

		slot5, slot6_2 = nil
		slot5 = SYSTEM_ACT_BOSS
		slot6_2 = slot0_1.contextData.normalStageIDs[slot1_2]
		slot7 = slot0_1.contextData.useOilLimit[slot1_2]

		if not slot0_1.contextData.activity:IsOilLimit(slot6_2) then
			slot7 = {
				0,
				0
			}
		end

		slot0_1:addSubLayers(Context.New({
			mediator = ActivityBossPreCombatMediator,
			viewComponent = ActivityBossPreCombatLayer,
			data = {
				system = slot5,
				stageId = slot6_2,
				actId = slot2_1.id,
				fleets = slot3,
				costLimit = slot7,
				OnConfirm = function (slot0_3)
					local slot1, slot2, slot3, slot4
					if not slot0_1.contextData.activity:checkBattleTimeInBossAct() then
						pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

						return
					end

					slot1 = getProxy(SettingsProxy):isTipActBossExchangeTicket()
					slot2 = getProxy(PlayerProxy):getRawData():getResource(slot0_1.contextData.TicketID) > 0 and (slot0_1.contextData.stageTickets[slot6_2] or 0) <= 0

					if slot1 == nil and slot2 then
						slot3 = Drop.New({
							type = DROP_TYPE_RESOURCE,
							id = slot0_1.contextData.TicketID or 1
						}):getIcon()
						slot4 = pg.MsgboxMgr.GetInstance()

						slot4:ShowMsgBox({
							noText = "text_inconsume",
							hideYes = true,
							content = i18n("tip_exchange_ticket", i18n(slot1_0[slot1_2])),
							custom = {
								{
									text = "text_consume",
									sound = SFX_CONFIRM,
									onCallback = function ()
										getProxy(SettingsProxy):setActBossExchangeTicketTip(1)

										slot0_1.contextData.ready2battleCb = slot0_3

										slot0_1:sendNotification(GAME.ACT_BOSS_EXCHANGE_TICKET, {
											stageId = slot6_2
										})
									end,
									btnType = pg.MsgboxMgr.BUTTON_BLUE_WITH_ICON,
									iconName = {
										slot3
									}
								}
							},
							onNo = function ()
								getProxy(SettingsProxy):setActBossExchangeTicketTip(0)
								slot0_3()
							end,
							onClose = function ()
							end
						})
					else
						slot3 = slot1 == 1

						if slot2 and slot3 then
							slot0_1.contextData.ready2battleCb = slot0_3

							slot0_1:sendNotification(GAME.ACT_BOSS_EXCHANGE_TICKET, {
								stageId = slot6_2
							})
						else
							slot0_3()
						end
					end
				end
			},
			onRemoved = function ()
				slot0_1.viewComponent:updateEditPanel()
			end
		}))
	end)
	slot0_1:bind(slot0_0.ON_EX_PRECOMBAT, function (slot0, slot1, slot2_2)
		local slot3, slot4_2, slot5_2
		slot3 = slot1_1:getActivityFleets()[slot2_1.id]

		if not slot3 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("elite_disable_no_fleet"))

			return
		end

		slot3[slot1]:RemoveUnusedItems()

		if slot3[slot1]:isLegalToFight() ~= true then
			pg.TipsMgr.GetInstance():ShowTips(i18n("elite_disable_formation_unsatisfied"))

			return
		end

		slot4_2 = slot3[slot1 + 10]

		slot4_2:RemoveUnusedItems()

		slot4_2 = {
			slot3[slot1],
			slot3[slot1 + 10]
		}
		slot5_2 = slot2_1.id

		if _.any(slot4_2, function (slot0)
			local slot1, slot2
			slot1, slot2 = slot0:HaveShipsInEvent()

			if slot1 then
				pg.TipsMgr.GetInstance():ShowTips(slot2)

				return true
			end

			return _.any(slot0:getShipIds(), function (slot0)
				local slot1, slot2, slot3
				slot1 = getProxy(BayProxy):RawGetShipById(slot0)

				if not slot1 then
					return
				end

				slot2, slot3 = ShipStatus.ShipStatusCheck("inActivity", slot1, nil, {
					inActivity = slot5_2
				})

				if not slot2 then
					pg.TipsMgr.GetInstance():ShowTips(slot3)

					return true
				end
			end)
		end) then
			return
		end

		seriesAsync({
			function (slot0_3)
				local slot2, slot1_3
				slot1_3 = "NG0017"

				if not slot2_2 and not pg.NewStoryMgr.GetInstance():IsPlayed(slot1_3) then
					slot2 = pg.MsgboxMgr.GetInstance()

					slot2:ShowMsgBox({
						hideYes = false,
						showStopRemind = true,
						hideNo = false,
						helps = pg.gametip.worldbossex_help.tip,
						type = MSGBOX_TYPE_HELP,
						stopRamindContent = i18n("dont_remind"),
						onYes = function ()
							if pg.MsgboxMgr.GetInstance().stopRemindToggle.isOn then
								pg.m02:sendNotification(GAME.STORY_UPDATE, {
									storyId = slot1_3
								})
							end

							slot0_3()
						end,
						onNo = function ()
							if pg.MsgboxMgr.GetInstance().stopRemindToggle.isOn then
								pg.m02:sendNotification(GAME.STORY_UPDATE, {
									storyId = slot1_3
								})
							end
						end
					})
				else
					slot0_3()
				end
			end,
			function (slot0)
				local slot1, slot2, slot3
				slot1, slot2 = nil
				slot1 = slot2_2 and SYSTEM_BOSS_EXPERIMENT or SYSTEM_HP_SHARE_ACT_BOSS
				slot2 = slot0_1.contextData.exStageID
				slot3 = slot0_1.contextData.useOilLimit[4]

				if not slot0_1.contextData.activity:IsOilLimit(slot2) then
					slot3 = {
						0,
						0
					}
				end

				slot0_1:addSubLayers(Context.New({
					mediator = ActivityBossPreCombatMediator,
					viewComponent = ActivityBossPreCombatLayer,
					data = {
						system = slot1,
						stageId = slot2,
						actId = slot2_1.id,
						fleets = slot4_2,
						costLimit = slot3,
						OnConfirm = function (slot0)
							if not slot0_1.contextData.activity:checkBattleTimeInBossAct() then
								pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

								return
							end

							slot0()
						end
					}
				}))
			end
		})
	end)
	slot0_1:bind(slot0_0.ON_SP_PRECOMBAT, function (slot0, slot1)
		local slot2, slot3_2, slot4_2
		slot2 = slot1_1:getActivityFleets()[slot2_1.id]

		if not slot2 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("elite_disable_no_fleet"))

			return
		end

		slot2[slot1]:RemoveUnusedItems()

		if slot2[slot1]:isLegalToFight() ~= true then
			pg.TipsMgr.GetInstance():ShowTips(i18n("elite_disable_formation_unsatisfied"))

			return
		end

		slot3_2 = slot2[slot1 + 10]

		slot3_2:RemoveUnusedItems()

		slot3_2 = {
			slot2[slot1],
			slot2[slot1 + 10]
		}
		slot4_2 = slot2_1.id

		if _.any(slot3_2, function (slot0)
			local slot1, slot2
			slot1, slot2 = slot0:HaveShipsInEvent()

			if slot1 then
				pg.TipsMgr.GetInstance():ShowTips(slot2)

				return true
			end

			return _.any(slot0:getShipIds(), function (slot0)
				local slot1, slot2, slot3
				slot1 = getProxy(BayProxy):RawGetShipById(slot0)

				if not slot1 then
					return
				end

				slot2, slot3 = ShipStatus.ShipStatusCheck("inActivity", slot1, nil, {
					inActivity = slot4_2
				})

				if not slot2 then
					pg.TipsMgr.GetInstance():ShowTips(slot3)

					return true
				end
			end)
		end) then
			return
		end

		seriesAsync({
			function (slot0)
				local slot1, slot2
				slot1, slot2 = nil

				slot0_1:addSubLayers(Context.New({
					mediator = ActivityBossPreCombatMediator,
					viewComponent = ActivityBossPreCombatLayer,
					data = {
						system = SYSTEM_ACT_BOSS_SP,
						stageId = slot0_1.contextData.spStageID,
						actId = slot2_1.id,
						fleets = slot3_2,
						costLimit = {
							0,
							0
						},
						OnConfirm = function (slot0)
							if not slot0_1.contextData.activity:checkBattleTimeInBossAct() then
								pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

								return
							end

							slot0()
						end
					}
				}))
			end
		})
	end)
	slot0_1:bind(slot0_0.ON_COMMIT_FLEET, function ()
		slot1_1:commitActivityFleet(slot2_1.id)
	end)
	slot0_1:bind(slot0_0.ON_FLEET_RECOMMEND, function (slot0, slot1)
		slot1_1:recommendActivityFleet(slot2_1.id, slot1)

		slot0_1.contextData.actFleets = slot1_1:getActivityFleets()[slot2_1.id]

		slot0_1.viewComponent:updateEditPanel()
	end)
	slot0_1:bind(slot0_0.ON_FLEET_CLEAR, function (slot0, slot1)
		local slot2, slot3
		slot2 = slot1_1:getActivityFleets()[slot2_1.id]
		slot3 = slot2[slot1]

		slot3:clearFleet()
		slot1_1:updateActivityFleet(slot2_1.id, slot1, slot3)

		slot0_1.contextData.actFleets = slot2

		slot0_1.viewComponent:updateEditPanel()
	end)
	slot0_1:bind(slot0_0.ON_OPEN_DOCK, function (slot0, slot1)
		local slot3, slot5, slot6, slot7, slot8
		slot3 = slot1.shipVO
		slot5 = slot1.teamType
		slot6, slot7, slot8 = slot0_1.getDockCallbackFuncs4ActicityFleet(slot3, slot1.fleetIndex, slot5)

		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.DOCKYARD, {
			selectedMin = 0,
			useBlackBlock = true,
			selectedMax = 1,
			leastLimitMsg = i18n("ship_formationMediator_leastLimit"),
			quitTeam = slot3 ~= nil,
			teamFilter = slot5,
			leftTopInfo = i18n("word_formation"),
			onShip = slot6,
			confirmSelect = slot7,
			onSelected = slot8,
			hideTagFlags = setmetatable({
				inActivity = slot2_1.id
			}, {
				__index = ShipStatus.TAG_HIDE_ACTIVITY_BOSS
			}),
			otherSelectedIds = slot1.fleet,
			ignoredIds = pg.ShipFlagMgr.GetInstance():FilterShips({
				isActivityNpc = true
			})
		})
	end)
	slot0_1:bind(slot0_0.ON_FLEET_SHIPINFO, function (slot0, slot1)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.SHIPINFO, {
			shipId = slot1.shipId,
			shipVOs = slot1.shipVOs
		})
	end)
	slot0_1:bind(slot0_0.COMMANDER_FORMATION_OP, function (slot0, slot1)
		slot0_1:sendNotification(GAME.COMMANDER_FORMATION_OP, {
			data = slot1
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
	slot0_1:bind(slot0_0.ON_SELECT_COMMANDER, function (slot0, slot1_2, slot2_2)
		local slot3_2, slot4_2, slot5_2
		slot3_2 = slot1_1:getActivityFleets()[slot2_1.id]
		slot4_2 = slot3_2[slot1_2]
		slot5_2 = slot4_2:getCommanders()

		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.COMMANDERCAT, {
			maxCount = 1,
			mode = CommanderCatScene.MODE_SELECT,
			activeCommander = slot5_2[slot2_2],
			fleetType = CommanderCatScene.FLEET_TYPE_ACTBOSS,
			ignoredIds = {},
			onCommander = function (slot0)
				return true
			end,
			onSelected = function (slot0, slot1)
				local slot2, slot4
				slot2 = slot0[1]
				slot4 = getProxy(CommanderProxy):getCommanderById(slot2)

				for slot8, slot9 in pairs(slot3_2) do
					if slot8 == slot1_2 then
						for slot13, slot14 in pairs(slot5_2) do
							if slot14.groupId == slot4.groupId and slot13 ~= slot2_2 then
								pg.TipsMgr.GetInstance():ShowTips(i18n("commander_can_not_select_same_group"))

								return
							end
						end
					elseif slot8 == slot0_0.GetPairedFleetIndex(slot1_2) then
						for slot14, slot15 in pairs(slot9:getCommanders()) do
							if slot2 == slot15.id then
								pg.TipsMgr.GetInstance():ShowTips(i18n("commander_is_in_fleet_already"))

								return
							end
						end
					end
				end

				slot4_2:updateCommanderByPos(slot2_2, slot4)
				slot1_1:updateActivityFleet(slot2_1.id, slot1_2, slot4_2)
				slot1()
			end,
			onQuit = function (slot0)
				slot4_2:updateCommanderByPos(slot2_2, nil)
				slot1_1:updateActivityFleet(slot2_1.id, slot1_2, slot4_2)
				slot0()
			end
		})
	end)
	slot0_1:bind(slot0_0.ON_PERFORM_COMBAT, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.BEGIN_STAGE, {
			memory = true,
			mainFleetId = 1,
			system = SYSTEM_PERFORM,
			stageId = slot1,
			exitCallback = slot2
		})
	end)
	slot0_1:bind(PreCombatMediator.BEGIN_STAGE_PROXY, function (slot0, slot1)
		slot0_1:sendNotification(PreCombatMediator.BEGIN_STAGE_PROXY, {
			curFleetId = slot1
		})
	end)
	slot0_1:bind(slot0_0.ONEN_BUFF_SELECT, function (slot0)
		local slot1_2
		slot1_2 = ActivityBossBuffSelectLayer;

		(function (slot0)
			local slot1
			if not slot0 or slot0:isEnd() then
				return
			end

			slot1 = slot0:getConfig("config_client").buff_scene

			if not slot1 then
				return
			end

			slot1_2 = _G[slot1]
		end)(slot0_1.contextData.activity)
		slot0_1:addSubLayers(Context.New({
			mediator = ActivityBossBuffSelectMediator,
			viewComponent = slot1_2,
			data = {
				spEnemyInfo = slot0_1.contextData.activity:GetBossConfig():GetSPEnemy(),
				score = slot0_1.contextData.activity:GetHighestScore()
			}
		}))
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		ActivityProxy.ACTIVITY_ADDED,
		ActivityProxy.ACTIVITY_UPDATED,
		GAME.SUBMIT_TASK_DONE,
		PlayerProxy.UPDATED,
		GAME.BEGIN_STAGE_DONE,
		GAME.ACT_NEW_PT_DONE,
		GAME.ACT_BOSS_EXCHANGE_TICKET_DONE,
		GAME.GET_POWERRANK_DONE,
		ActivityBossBuffSelectMediator.ON_START,
		GAME.COMMANDER_ACTIVITY_FORMATION_OP_DONE,
		CommanderProxy.PREFAB_FLEET_UPDATE,
		GAME.START_CHAPTER_AUTO_DONE,
		GAME.END_CHAPTER_AUTO_DONE,
		GAME.ADD_CHAPTER_AUTO_TIME_DONE,
		GAME.ZERO_HOUR_OP_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == ActivityProxy.ACTIVITY_ADDED or slot2 == ActivityProxy.ACTIVITY_UPDATED then
		if slot3.id == slot0.contextData.ptActId then
			if slot0.contextData.ptData then
				slot0.contextData.ptData:Update(slot3)
			else
				slot0.contextData.ptData = ActivityBossPtData.New(slot3)
			end

			slot0:UpdateView()
		elseif slot3.id == slot0.contextData.activityID then
			slot0:UpdateActivityData(slot3)
			slot0:UpdateView()
		end
	elseif slot2 == PlayerProxy.UPDATED then
		slot0:RequestAndUpdateView()
	elseif slot2 == GAME.BEGIN_STAGE_DONE then
		slot0.contextData.editFleet = nil

		if not getProxy(ContextProxy):getContextByMediator(PreCombatMediator) then
			slot0:sendNotification(GAME.GO_SCENE, SCENE.COMBATLOAD, slot3)
		end
	elseif slot2 == GAME.ACT_BOSS_EXCHANGE_TICKET_DONE then
		if slot0.contextData.ready2battleCb then
			slot0.contextData.ready2battleCb()

			slot0.contextData.ready2battleCb = nil
		end
	elseif slot2 == GAME.GET_POWERRANK_DONE then
		if slot3.type == PowerRank.TYPE_ACT_BOSS_BATTLE then
			slot0:UpdateRankData(slot3.list)
		end
	elseif slot2 == GAME.ACT_NEW_PT_DONE then
		slot0.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3.awards)
	elseif slot2 == GAME.COMMANDER_ACTIVITY_FORMATION_OP_DONE then
		slot4 = getProxy(FleetProxy):getActivityFleets()[slot3.actId]
		slot0.contextData.actFleets = slot4

		slot0.viewComponent:updateEditPanel()
		slot0.viewComponent:updateCommanderFleet(slot4[slot3.fleetId])
	elseif slot2 == CommanderProxy.PREFAB_FLEET_UPDATE then
		slot0.viewComponent:setCommanderPrefabs(getProxy(CommanderProxy):getPrefabFleet())
		slot0.viewComponent:updateCommanderPrefab()
	elseif slot2 == ActivityBossBuffSelectMediator.ON_START then
		slot0.viewComponent:ShowSPFleet()
	elseif slot2 == GAME.START_CHAPTER_AUTO_DONE then
		slot0.viewComponent:OnStartChapterAuto(slot3)
	elseif slot2 == GAME.END_CHAPTER_AUTO_DONE then
		slot0.viewComponent:OnEndChapterAuto(slot3)
		slot0:addSubLayers(Context.New({
			viewComponent = ChapterAutoTotalRewardLayer,
			mediator = ChapterAutoTotalRewardMediator,
			data = {
				rewards = slot3.awards,
				totalTimes = slot3.allCnt,
				finishTimes = slot3.finishCnt,
				proficiency = slot3.proficiency
			}
		}), true)
	elseif slot2 == GAME.ADD_CHAPTER_AUTO_TIME_DONE then
		slot0.viewComponent:OnAddChapterAutoTimeDone(slot3)
	elseif slot2 == GAME.ZERO_HOUR_OP_DONE then
		slot0.viewComponent:OnZeroHour(slot3)
	end
end

slot0_0.RequestAndUpdateView = function(slot0)
	slot0:sendNotification(GAME.ACTIVITY_BOSS_PAGE_UPDATE, {
		activity_id = slot0.contextData.activityID
	})
end

slot0_0.UpdateView = function(slot0)
	slot0.viewComponent:UpdateView()
end

slot0_0.UpdateRankData = function(slot0, slot1)
	slot0.viewComponent:UpdateRank(slot1)
end

slot0_0.UpdateActivityData = function(slot0, slot1)
	slot0.contextData.activity = slot1
	slot0.contextData.bossHP = slot1:GetBossHP()
	slot0.contextData.mileStones = slot1:GetMileStones()
	slot0.contextData.stageTickets = slot1:GetTickets()
end

slot0_0.getDockCallbackFuncs4ActicityFleet = function(slot0_1, slot1_1, slot2_1)
	local slot3_1, slot4_1, slot5_1, slot8_1
	slot3_1 = getProxy(BayProxy)
	slot4_1 = getProxy(FleetProxy)
	slot5_1 = getProxy(ActivityProxy)
	slot5_1 = slot5_1:getActivityByType(ActivityConst.ACTIVITY_TYPE_BOSS_BATTLE_MARK_2)
	slot8_1 = slot4_1:getActivityFleets()[slot5_1.id][slot1_1]

	return function (slot0, slot1)
		local slot2, slot3
		slot2, slot3 = ShipStatus.ShipStatusCheck("inActivity", slot0, slot1, {
			inActivity = slot5_1.id
		})

		if not slot2 then
			return slot2, slot3
		end

		if slot0_1 and slot0_1:isSameKind(slot0) then
			return true
		end

		for slot7, slot8 in ipairs(slot8_1.ships) do
			if slot0:isSameKind(slot3_1:getShipById(slot8)) then
				return false, i18n("ship_formationMediator_changeNameError_sameShip")
			end
		end

		return true
	end, function (slot0, slot1, slot2)
		slot1()
	end, function (slot0)
		local slot1
		if slot0_1 then
			slot8_1:removeShip(slot0_1)
		end

		if #slot0 > 0 then
			slot1 = slot3_1:getShipById(slot0[1])

			if not slot8_1:containShip(slot1) then
				slot8_1:insertShip(slot1, nil, slot2_1)
			elseif slot0_1 then
				slot8_1:insertShip(slot0_1, nil, slot2_1)
			end

			slot8_1:RemoveUnusedItems()
		end

		slot4_1:updateActivityFleet(slot5_1.id, slot1_1, slot8_1)
	end
end

return slot0_0

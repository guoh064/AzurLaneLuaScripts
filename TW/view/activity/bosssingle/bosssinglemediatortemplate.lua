local slot0_0
slot0_0 = class("BossSingleMediatorTemplate", import("view.base.ContextMediator"))
slot0_0.GO_SCENE = "BossSingleMediatorTemplate.GO_SCENE"
slot0_0.GO_SUBLAYER = "BossSingleMediatorTemplate.GO_SUBLAYER"
slot0_0.ON_PRECOMBAT = "BossSingleMediatorTemplate:ON_PRECOMBAT"
slot0_0.ON_COMMIT_FLEET = "BossSingleMediatorTemplate:ON_COMMIT_FLEET"
slot0_0.ON_FLEET_RECOMMEND = "BossSingleMediatorTemplate:ON_FLEET_RECOMMEND"
slot0_0.ON_FLEET_CLEAR = "BossSingleMediatorTemplate:ON_FLEET_CLEAR"
slot0_0.ON_OPEN_DOCK = "BossSingleMediatorTemplate:ON_OPEN_DOCK"
slot0_0.ON_FLEET_SHIPINFO = "BossSingleMediatorTemplate:ON_FLEET_SHIPINFO"
slot0_0.ON_SELECT_COMMANDER = "BossSingleMediatorTemplate:ON_SELECT_COMMANDER"
slot0_0.COMMANDER_FORMATION_OP = "BossSingleMediatorTemplate:COMMANDER_FORMATION_OP"
slot0_0.ON_COMMANDER_SKILL = "BossSingleMediatorTemplate:ON_COMMANDER_SKILL"
slot0_0.ON_PERFORM_COMBAT = "BossSingleMediatorTemplate:ON_PERFORM_COMBAT"

slot0_0.GetPairedFleetIndex = function(slot0)
	if slot0 < Fleet.SUBMARINE_FLEET_ID then
		return slot0 + 10
	else
		return slot0 - 10
	end
end

slot0_0.BindBattleEvents = function(slot0_1)
	local slot2, slot3, slot5, slot6, slot1_1
	slot0_1.contextData.mediatorClass = slot0_1.class
	slot1_1 = getProxy(FleetProxy)
	slot2 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_BOSSSINGLE)

	if not slot2 then
		return
	end

	slot0_1.contextData.bossActivity = slot2
	slot0_1.contextData.activityID = slot2.id
	slot0_1.contextData.stageIDs = slot2:GetStageIDs()
	slot0_1.contextData.useOilLimit = slot2:GetOilLimits()
	slot3 = getProxy(FleetProxy)
	slot0_1.contextData.actFleets = slot3:getActivityFleets()[slot0_1.contextData.activityID]
	slot5 = getProxy(CommanderProxy)
	slot6 = slot0_1.viewComponent

	slot6:setCommanderPrefabs(slot5:getPrefabFleet())

	slot6 = pg.GuildMsgBoxMgr.GetInstance()

	slot6:NotificationForBattle()
	slot0_1:bind(slot0_0.GO_SCENE, function (slot0, slot1, ...)
		slot0_1:sendNotification(GAME.GO_SCENE, slot1, ...)
	end)
	slot0_1:bind(slot0_0.GO_SUBLAYER, function (slot0, slot1, slot2)
		slot0_1:addSubLayers(slot1, nil, slot2)
	end)
	slot0_1:bind(ActivityMediator.EVENT_PT_OPERATION, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ACT_NEW_PT, slot1)
	end)
	slot0_1:bind(slot0_0.ON_PRECOMBAT, function (slot0, slot1)
		local slot2, slot3, slot5, slot6, slot4_2
		slot2 = slot1_1:getActivityFleets()[slot0_1.contextData.activityID]

		if not slot2 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("elite_disable_no_fleet"))

			return
		end

		slot2[slot1]:RemoveUnusedItems()

		if slot2[slot1]:isLegalToFight() ~= true then
			pg.TipsMgr.GetInstance():ShowTips(i18n("elite_disable_formation_unsatisfied"))

			return
		end

		slot3 = slot2[slot1 + 10]

		slot3:RemoveUnusedItems()

		slot3 = {
			slot2[slot1],
			slot2[slot1 + 10]
		}
		slot4_2 = slot0_1.contextData.activityID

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

		slot5, slot6 = nil

		slot0_1:addSubLayers(Context.New({
			mediator = BossSinglePreCombatMediator,
			viewComponent = BossSinglePreCombatLayer,
			data = {
				system = SYSTEM_BOSS_SINGLE,
				stageId = slot0_1.contextData.stageIDs[slot1],
				actId = slot0_1.contextData.activityID,
				fleets = slot3,
				costLimit = slot0_1.contextData.useOilLimit[slot1]
			},
			onRemoved = function ()
				slot0_1.viewComponent:updateEditPanel()
			end
		}))
	end)
	slot0_1:bind(slot0_0.ON_COMMIT_FLEET, function ()
		slot1_1:commitActivityFleet(slot0_1.contextData.activityID)
	end)
	slot0_1:bind(slot0_0.ON_FLEET_RECOMMEND, function (slot0, slot1)
		slot1_1:recommendActivityFleet(slot0_1.contextData.activityID, slot1)

		slot0_1.contextData.actFleets = slot1_1:getActivityFleets()[slot0_1.contextData.activityID]

		slot0_1.viewComponent:updateEditPanel()
	end)
	slot0_1:bind(slot0_0.ON_FLEET_CLEAR, function (slot0, slot1)
		local slot2, slot3
		slot2 = slot1_1:getActivityFleets()[slot0_1.contextData.activityID]
		slot3 = slot2[slot1]

		slot3:clearFleet()
		slot1_1:updateActivityFleet(slot0_1.contextData.activityID, slot1, slot3)

		slot0_1.contextData.actFleets = slot2

		slot0_1.viewComponent:updateEditPanel()
	end)
	slot0_1:bind(slot0_0.ON_OPEN_DOCK, function (slot0, slot1)
		local slot3, slot5, slot7, slot8, slot9
		slot3 = slot1.shipVO
		slot5 = slot1.teamType
		slot7, slot8, slot9 = slot0_1.getDockCallbackFuncs4ActicityFleet(slot3, slot1.fleetIndex, slot5)

		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.DOCKYARD, {
			selectedMin = 0,
			useBlackBlock = true,
			selectedMax = 1,
			leastLimitMsg = i18n("ship_formationMediator_leastLimit"),
			quitTeam = slot3 ~= nil,
			teamFilter = slot5,
			leftTopInfo = i18n("word_formation"),
			onShip = slot7,
			confirmSelect = slot8,
			onSelected = slot9,
			hideTagFlags = setmetatable({
				inActivity = slot0_1.contextData.activityID or 5620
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
		slot3_2 = slot1_1:getActivityFleets()[slot0_1.contextData.activityID]
		slot4_2 = slot3_2[slot1_2]
		slot5_2 = slot4_2:getCommanders()

		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.COMMANDERCAT, {
			maxCount = 1,
			mode = CommanderCatScene.MODE_SELECT,
			activeCommander = slot5_2[slot2_2],
			fleetType = CommanderCatScene.FLEET_TYPE_BOSSSINGLE,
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
				slot1_1:updateActivityFleet(slot0_1.contextData.activityID, slot1_2, slot4_2)
				slot1()
			end,
			onQuit = function (slot0)
				slot4_2:updateCommanderByPos(slot2_2, nil)
				slot1_1:updateActivityFleet(slot0_1.contextData.activityID, slot1_2, slot4_2)
				slot0()
			end
		})
	end)
	slot0_1:bind(PreCombatMediator.BEGIN_STAGE_PROXY, function (slot0, slot1)
		slot0_1:sendNotification(PreCombatMediator.BEGIN_STAGE_PROXY, {
			curFleetId = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_PERFORM_COMBAT, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.BEGIN_STAGE, {
			system = SYSTEM_PERFORM,
			stageId = slot1,
			exitCallback = slot2
		})
	end)
end

slot0_0.GetBattleHanldDic = function(slot0)
	return {
		[GAME.BEGIN_STAGE_DONE] = function (slot0, slot1)
			slot2 = slot1:getBody()
			slot0.contextData.editFleet = nil

			if not getProxy(ContextProxy):getContextByMediator(PreCombatMediator) then
				slot0:sendNotification(GAME.GO_SCENE, SCENE.COMBATLOAD, slot2)
			end
		end,
		[GAME.COMMANDER_ACTIVITY_FORMATION_OP_DONE] = function (slot0, slot1)
			slot2 = slot1:getBody()
			slot3 = getProxy(FleetProxy):getActivityFleets()[slot2.actId]
			slot0.contextData.actFleets = slot3

			slot0.viewComponent:updateEditPanel()
			slot0.viewComponent:updateCommanderFleet(slot3[slot2.fleetId])
		end,
		[CommanderProxy.PREFAB_FLEET_UPDATE] = function (slot0, slot1)
			slot2 = slot1:getBody()

			slot0.viewComponent:setCommanderPrefabs(getProxy(CommanderProxy):getPrefabFleet())
			slot0.viewComponent:updateCommanderPrefab()
		end
	}
end

slot0_0.getDockCallbackFuncs4ActicityFleet = function(slot0_1, slot1_1, slot2_1)
	local slot3_1, slot4_1, slot5_1, slot8_1
	slot3_1 = getProxy(BayProxy)
	slot4_1 = getProxy(FleetProxy)
	slot5_1 = getProxy(ActivityProxy)
	slot5_1 = slot5_1:getActivityByType(ActivityConst.ACTIVITY_TYPE_BOSSSINGLE)
	slot8_1 = slot4_1:getActivityFleets()[slot5_1.id][slot1_1]

	return function (slot0, slot1)
		local slot2, slot3, slot4, slot5
		slot2, slot3 = ShipStatus.ShipStatusCheck("inActivity", slot0, slot1, {
			inActivity = slot5_1.id
		})

		if not slot2 then
			return slot2, slot3
		end

		if slot0_1 and slot0_1:isSameKind(slot0) then
			return true
		end

		slot4 = ipairs
		slot5 = slot8_1.ships or {}

		for slot7, slot8 in slot4(slot5) do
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

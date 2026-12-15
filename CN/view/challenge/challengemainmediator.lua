local slot0_0
slot0_0 = class("ChallengeMainMediator", import("..base.ContextMediator"))
slot0_0.ON_COMMIT_FLEET = "ChallengeMainMediator:ON_COMMIT_FLEET"
slot0_0.ON_FLEET_SHIPINFO = "ChallengeMainMediator:ON_FLEET_SHIPINFO"
slot0_0.ON_PRECOMBAT = "ChallengeMainMediator:ON_PRECOMBAT"
slot0_0.ON_SELECT_ELITE_COMMANDER = "ChallengeMainMediator:ON_SELECT_ELITE_COMMANDER"
slot0_0.ON_OPEN_RANK = "ChallengeMainMediator:ON_OPEN_RANK"
slot0_0.COMMANDER_FORMATION_OP = "ChallengeMainMediator:COMMANDER_FORMATION_OP"
slot0_0.ON_COMMANDER_SKILL = "ChallengeMainMediator:ON_COMMANDER_SKILL"

slot0_0.register = function(slot0_1)
	local slot1_1, slot3_1, slot4_1
	slot1_1 = getProxy(FleetProxy)
	slot3_1 = getProxy(ChallengeProxy)
	slot4_1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_CHALLENGE)

	slot0_1:bind(slot0_0.ON_OPEN_RANK, function ()
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.BILLBOARD, {
			page = PowerRank.TYPE_CHALLENGE
		})
	end)
	slot0_1:bind(ChallengeConst.CLICK_GET_AWARD_BTN, function (slot0, slot1)
		slot0_1:sendNotification(GAME.SUBMIT_TASK, slot1)
	end)
	slot0_1:bind(ChallengeConst.RESET_DATA_EVENT, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.CHALLENGE2_RESET, {
			mode = slot1,
			isInfiniteSeasonClear = slot2
		})
	end)
	slot0_1:bind(ActivityFleetPanel.ON_OPEN_DOCK, function (slot0, slot1)
		local slot2, slot4, slot5, slot6, slot8, slot9, slot10, slot11
		slot2 = slot1.shipType
		slot4 = slot1.shipVO
		slot5 = slot1.fleet
		slot6 = slot1.teamType
		slot8 = getProxy(BayProxy):getRawData()
		slot0_1.contextData.editFleet = true
		slot9, slot10, slot11 = slot0_1:getDockCallbackFuncs(slot5, slot4, slot1.fleetIndex, slot6)

		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.DOCKYARD, {
			selectedMin = 0,
			useBlackBlock = true,
			selectedMax = 1,
			leastLimitMsg = i18n("ship_formationMediator_leastLimit"),
			quitTeam = slot4 ~= nil,
			teamFilter = slot6,
			leftTopInfo = i18n("word_formation"),
			onShip = slot9,
			confirmSelect = slot10,
			onSelected = slot11,
			hideTagFlags = setmetatable({
				inActivity = slot4_1.id
			}, {
				__index = ShipStatus.TAG_HIDE_CHALLENGE
			}),
			otherSelectedIds = slot5,
			ignoredIds = pg.ShipFlagMgr.GetInstance():FilterShips({
				isActivityNpc = true
			})
		})
	end)
	slot0_1:bind(slot0_0.ON_COMMIT_FLEET, function ()
		slot1_1:commitActivityFleet(slot4_1.id)
	end)
	slot0_1:bind(slot0_0.ON_FLEET_SHIPINFO, function (slot0, slot1)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.SHIPINFO, {
			shipId = slot1.shipId,
			shipVOs = slot1.shipVOs
		})

		slot0_1.contextData.editFleet = true
	end)
	slot0_1:bind(ActivityFleetPanel.ON_FLEET_RECOMMEND, function (slot0, slot1)
		slot1_1:recommendActivityFleet(slot4_1.id, slot1)
		slot0_1.viewComponent:setFleet(slot1_1:getActivityFleets()[slot4_1.id])
		slot0_1.viewComponent:updateEditPanel()
	end)
	slot0_1:bind(ActivityFleetPanel.ON_FLEET_CLEAR, function (slot0, slot1)
		local slot2, slot3
		slot2 = slot1_1:getActivityFleets()[slot4_1.id]
		slot3 = slot2[slot1]

		slot3:clearFleet()
		slot1_1:updateActivityFleet(slot4_1.id, slot1, slot3)
		slot0_1.viewComponent:setFleet(slot2)
		slot0_1.viewComponent:updateEditPanel()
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
	slot0_1:bind(slot0_0.ON_SELECT_ELITE_COMMANDER, function (slot0, slot1_2, slot2_2)
		local slot3_2, slot4_2, slot5_2
		slot3_2 = slot1_1:getActivityFleets()[slot4_1.id]
		slot4_2 = slot3_2[slot1_2]
		slot5_2 = slot4_2:getCommanders()

		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.COMMANDERCAT, {
			maxCount = 1,
			mode = CommanderCatScene.MODE_SELECT,
			activeCommander = slot5_2[slot2_2],
			ignoredIds = {},
			fleetType = CommanderCatScene.FLEET_TYPE_CHALLENGE,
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
					else
						for slot14, slot15 in pairs(slot9:getCommanders()) do
							if slot2 == slot15.id then
								pg.TipsMgr.GetInstance():ShowTips(i18n("commander_is_in_fleet_already"))

								return
							end
						end
					end
				end

				slot4_2:updateCommanderByPos(slot2_2, slot4)
				slot1_1:updateActivityFleet(slot4_1.id, slot1_2, slot4_2)
				slot1()
			end,
			onQuit = function (slot0)
				slot4_2:updateCommanderByPos(slot2_2, nil)
				slot1_1:updateActivityFleet(slot4_1.id, slot1_2, slot4_2)
				slot0()
			end
		})

		slot0_1.contextData.editFleet = true
	end)
	slot0_1:bind(slot0_0.ON_PRECOMBAT, function (slot0, slot1)
		local slot5
		if slot1_1:checkActivityFleet(slot4_1.id) ~= true then
			pg.TipsMgr.GetInstance():ShowTips(i18n("elite_disable_no_fleet"))

			return
		end

		slot5 = slot1_1:getActivityFleets()[slot4_1.id][slot1 + 1]:isLegalToFight()

		if slot5 == TeamType.Vanguard then
			pg.TipsMgr.GetInstance():ShowTips(i18n("ship_vo_vanguardFleet_must_hasShip"))

			return
		elseif slot5 == TeamType.Main then
			pg.TipsMgr.GetInstance():ShowTips(i18n("ship_vo_mainFleet_must_hasShip"))

			return
		end

		slot0_1.viewComponent:hideFleetEdit()

		if not slot3_1:getUserChallengeInfo(slot1) then
			slot0_1:sendNotification(GAME.CHALLENGE2_INITIAL, {
				mode = slot1
			})

			return
		end

		slot0_1:addSubLayers(Context.New({
			mediator = ChallengePreCombatMediator,
			viewComponent = ChallengePreCombatLayer,
			data = {
				system = SYSTEM_CHALLENGE,
				actId = slot4_1.id,
				mode = slot1,
				func = function ()
					slot0_1:tryBattle()
				end
			}
		}))
	end)
	slot0_1.viewComponent:setFleet(slot1_1:getActivityFleets()[slot4_1.id])
	slot0_1.viewComponent:setCommanderPrefabs(getProxy(CommanderProxy):getPrefabFleet())
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.CHALLENGE2_INITIAL_DONE,
		GAME.CHALLENGE2_RESET_DONE,
		GAME.CHALLENGE2_INFO_DONE,
		GAME.SUBMIT_TASK_DONE,
		CommanderProxy.PREFAB_FLEET_UPDATE,
		GAME.COMMANDER_ACTIVITY_FORMATION_OP_DONE
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9
	slot2 = slot1:getName()
	slot3 = slot1:getBody()
	slot4 = getProxy(ChallengeProxy)
	slot5 = getProxy(ActivityProxy)
	slot6 = getProxy(FleetProxy)

	if slot2 == GAME.CHALLENGE2_INITIAL_DONE then
		slot7 = slot3.mode
		slot8 = slot4:getUserChallengeInfo(slot7)
		slot9 = slot5:getActivityByType(ActivityConst.ACTIVITY_TYPE_CHALLENGE)

		slot0_1:addSubLayers(Context.New({
			mediator = ChallengePreCombatMediator,
			viewComponent = ChallengePreCombatLayer,
			data = {
				system = SYSTEM_CHALLENGE,
				actId = slot9.id,
				mode = slot7,
				func = function ()
					slot0_1:tryBattle()
				end
			}
		}))
		slot0_1.viewComponent:updateData()
		slot0_1.viewComponent:updatePaintingList()
		slot0_1.viewComponent:updateRoundText()
		slot0_1.viewComponent:updateSlider()
		slot0_1.viewComponent:updateFuncBtns()
	elseif slot2 == GAME.CHALLENGE2_RESET_DONE then
		if slot0_1.viewComponent.curMode == ChallengeProxy.MODE_INFINITE and not slot0_1.viewComponent:isFinishedCasualMode() then
			slot4:setCurMode(ChallengeProxy.MODE_CASUAL)
		end

		slot0_1.viewComponent:updateData()
		slot0_1.viewComponent:updateGrade(slot4:getChallengeInfo():getGradeList())
		slot0_1.viewComponent:updateSwitchModBtn()
		slot0_1.viewComponent:updatePaintingList()
		slot0_1.viewComponent:updateRoundText()
		slot0_1.viewComponent:updateSlider()
		slot0_1.viewComponent:updateFuncBtns()
	elseif slot2 == GAME.CHALLENGE2_INFO_DONE then
		if slot0_1.viewComponent.curMode == ChallengeProxy.MODE_INFINITE and not slot0_1.viewComponent:isFinishedCasualMode() then
			slot4:setCurMode(ChallengeProxy.MODE_CASUAL)
		end

		slot0_1.viewComponent:updateData()
		slot0_1.viewComponent:updateGrade(slot4:getChallengeInfo():getGradeList())
		slot0_1.viewComponent:updateTimePanel()
		slot0_1.viewComponent:updateSwitchModBtn()
		slot0_1.viewComponent:updatePaintingList()
		slot0_1.viewComponent:updateRoundText()
		slot0_1.viewComponent:updateSlider()
		slot0_1.viewComponent:updateFuncBtns()
	elseif slot2 == GAME.SUBMIT_TASK_DONE then
		slot7 = slot0_1.viewComponent

		slot7:emit(BaseUI.ON_ACHIEVE, slot3, function ()
			slot0_1.viewComponent:updateAwardPanel()
		end)
	elseif slot2 == CommanderProxy.PREFAB_FLEET_UPDATE then
		slot0_1.viewComponent:setCommanderPrefabs(getProxy(CommanderProxy):getPrefabFleet())
		slot0_1.viewComponent:updateCommanderPrefab()
	elseif slot2 == GAME.COMMANDER_ACTIVITY_FORMATION_OP_DONE then
		slot7 = slot6:getActivityFleets()[slot3.actId]

		slot0_1.viewComponent:setFleet(slot7)
		slot0_1.viewComponent:updateEditPanel()
		slot0_1.viewComponent:updateCommanderFleet(slot7[slot3.fleetId])
	end
end

slot0_0.getDockCallbackFuncs = function(slot0, slot1_1, slot2_1, slot3_1, slot4_1)
	local slot5_1, slot6_1, slot7_1, slot8_1
	slot5_1 = getProxy(BayProxy)
	slot6_1 = getProxy(FleetProxy)
	slot7_1 = getProxy(ActivityProxy)
	slot8_1 = slot7_1:getActivityByType(ActivityConst.ACTIVITY_TYPE_CHALLENGE)

	return function (slot0, slot1)
		local slot2, slot3
		slot2, slot3 = ShipStatus.ShipStatusCheck("inActivity", slot0, slot1, {
			inActivity = slot8_1.id
		})

		if not slot2 then
			return slot2, slot3
		end

		for slot7, slot8 in ipairs(slot1_1) do
			if slot0:isSameKind(slot5_1:getShipById(slot8)) then
				return false, i18n("ship_formationMediator_changeNameError_sameShip")
			end
		end

		return true
	end, function (slot0, slot1, slot2)
		slot1()
	end, function (slot0)
		local slot1, slot4
		slot1 = slot7_1:getActivityByType(ActivityConst.ACTIVITY_TYPE_CHALLENGE)
		slot4 = slot6_1:getActivityFleets()[slot1.id][slot3_1]

		if slot2_1 then
			slot4:removeShip(slot2_1)
		end

		if #slot0 > 0 then
			slot4:insertShip(slot5_1:getShipById(slot0[1]), nil, slot4_1)
		end

		slot6_1:updateActivityFleet(slot1.id, slot3_1, slot4)
	end
end

return slot0_0

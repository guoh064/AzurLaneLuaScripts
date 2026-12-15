local slot0_0
slot0_0 = class("LimitChallengePreCombatMediator", import("view.base.ContextMediator"))
slot0_0.ON_UPDATE_CUSTOM_FLEET = "LimitChallengePreCombatMediator:ON_UPDATE_CUSTOM_FLEET"
slot0_0.ON_START = "LimitChallengePreCombatMediator:ON_START"
slot0_0.BEGIN_STAGE = "LimitChallengePreCombatMediator:BEGIN_STAGE"
slot0_0.OPEN_SHIP_INFO = "LimitChallengePreCombatMediator:OPEN_SHIP_INFO"
slot0_0.CHANGE_FLEET_SHIP = "LimitChallengePreCombatMediator:CHANGE_FLEET_SHIP"
slot0_0.CHANGE_FLEET_SHIPS_ORDER = "LimitChallengePreCombatMediator:CHANGE_FLEET_SHIPS_ORDER"
slot0_0.REMOVE_SHIP = "LimitChallengePreCombatMediator:REMOVE_SHIP"
slot0_0.ON_AUTO = "LimitChallengePreCombatMediator:ON_AUTO"
slot0_0.ON_SUB_AUTO = "LimitChallengePreCombatMediator:ON_SUB_AUTO"
slot0_0.ON_CHANGE_FLEET = "LimitChallengePreCombatMediator:ON_CHANGE_FLEET"
slot0_0.ON_CMD_SKILL = "LimitChallengePreCombatMediator:ON_CMD_SKILL"
slot0_0.ON_SELECT_COMMANDER = "LimitChallengePreCombatMediator:ON_SELECT_COMMANDER"

slot0_0.register = function(slot0)
	local slot3
	slot0:bindEvent()

	slot0.ships = getProxy(BayProxy):getRawData()

	slot0.viewComponent:SetShips(slot0.ships)
	slot0.viewComponent:SetOpenCommander(pg.SystemOpenMgr.GetInstance():isOpenSystem(getProxy(PlayerProxy):getRawData().level, "CommanderCatMediator") and not LOCK_COMMANDER)

	slot3 = _.map({
		FleetProxy.CHALLENGE_FLEET_ID,
		FleetProxy.CHALLENGE_SUB_FLEET_ID
	}, function (slot0)
		return getProxy(FleetProxy):getFleetById(slot0)
	end)
	slot0.fleets = slot3
	slot0.contextData.fleets = slot3

	slot0.viewComponent:SetFleets(slot3)

	slot0.contextData.fleetIndex = slot0.contextData.fleetIndex or 1

	slot0.viewComponent:SetCurrentFleet(slot3[slot0.contextData.fleetIndex].id)
	slot0.viewComponent:SetSubFlag(slot3[#slot3]:isLegalToFight() == true)
	slot0.viewComponent:SetStageID(slot0.contextData.stageId)
end

slot0_0.bindEvent = function(slot0_1)
	slot0_1:bind(slot0_0.ON_CHANGE_FLEET, function (slot0, slot1)
		slot0_1:changeFleet(slot1)
	end)
	slot0_1:bind(slot0_0.ON_AUTO, function (slot0, slot1)
		slot0_1:onAutoBtn(slot1)
	end)
	slot0_1:bind(slot0_0.ON_SUB_AUTO, function (slot0, slot1)
		slot0_1:onAutoSubBtn(slot1)
	end)
	slot0_1:bind(slot0_0.CHANGE_FLEET_SHIPS_ORDER, function (slot0, slot1)
		slot0_1:refreshEdit(slot1)
	end)
	slot0_1:bind(slot0_0.REMOVE_SHIP, function (slot0, slot1, slot2)
		slot0_1:removeShipFromFleet(slot2, slot1)
		slot0_1:refreshEdit(slot2)
	end)
	slot0_1:bind(slot0_0.OPEN_SHIP_INFO, function (slot0, slot1, slot2)
		local slot3
		slot3 = {}

		for slot7, slot8 in ipairs(slot2:getShipIds()) do
			table.insert(slot3, slot0_1.ships[slot8])
		end

		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.SHIPINFO, {
			shipId = slot1,
			shipVOs = slot3
		})
	end)
	slot0_1:bind(slot0_0.CHANGE_FLEET_SHIP, function (slot0, slot1, slot2, slot3)
		local slot4, slot5, slot6, slot7
		slot4 = _.flatten(_.map(slot0_1.contextData.fleets, function (slot0)
			return slot0:GetRawShipIds()
		end))
		slot5, slot6, slot7 = slot0_0.getDockCallbackFuncs(slot1, slot2, slot3, slot4, slot0_1.contextData.actId)

		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.DOCKYARD, {
			selectedMin = 0,
			skipSelect = true,
			useBlackBlock = true,
			selectedMax = 1,
			energyDisplay = false,
			leastLimitMsg = i18n("battle_preCombatMediator_leastLimit"),
			quitTeam = slot1 ~= nil,
			teamFilter = slot3,
			onShip = slot5,
			confirmSelect = slot6,
			onSelected = slot7,
			hideTagFlags = ShipStatus.TAG_HIDE_CHALLENGE,
			blockTagFlags = {
				inEvent = true
			},
			otherSelectedIds = slot4,
			ignoredIds = pg.ShipFlagMgr.GetInstance():FilterShips({
				isActivityNpc = true
			})
		})
	end)
	slot0_1:bind(slot0_0.ON_UPDATE_CUSTOM_FLEET, function (slot0)
		_.each(slot0_1.contextData.fleets, function (slot0_3)
			local slot1_3
			slot1_3 = slot0_1

			slot1_3:sendNotification(GAME.UPDATE_FLEET, {
				fleet = slot0_3
			})

			slot1_3 = slot0_3:GetRawCommanderIds()

			_.each({
				1,
				2
			}, function (slot0)
				slot0_1:sendNotification(GAME.COOMMANDER_EQUIP_TO_FLEET, {
					fleetId = slot0_3.id,
					pos = slot0,
					commanderId = slot1_3[slot0] or 0
				})
			end)
		end)
	end)
	slot0_1:bind(slot0_0.ON_START, function (slot0)
		local slot1
		slot1 = slot0_1.viewComponent

		slot1:emit(slot0_0.ON_UPDATE_CUSTOM_FLEET)
		seriesAsync({
			function (slot0)
				local slot1_3
				for slot4 = 1, #slot0_1.contextData.fleets - 1 do
					if slot0_1.contextData.fleets[slot4]:isLegalToFight() ~= true then
						pg.TipsMgr.GetInstance():ShowTips(i18n("elite_disable_formation_unsatisfied"))

						return
					end
				end

				slot1_3 = {}

				if _.any(slot0_1.contextData.fleets, function (slot0)
					return _.any(slot0:GetRawShipIds(), function (slot0)
						local slot1
						slot1 = getProxy(BayProxy):RawGetShipById(slot0)

						if slot1_3[slot1:getGroupId()] then
							return true
						end

						slot1_3[slot1:getGroupId()] = true
					end)
				end) then
					pg.TipsMgr.GetInstance():ShowTips(i18n("guild_event_exist_same_kind_ship"))

					return
				end

				slot0()
			end,
			function (slot0)
				table.SerialIpairsAsync(slot0_1.contextData.fleets, function (slot0, slot1, slot2)
					local slot3, slot4, slot5
					slot3, slot4 = slot1:HaveShipsInEvent()

					if slot3 then
						pg.TipsMgr.GetInstance():ShowTips(slot4)

						return
					end

					slot5 = slot0_1.contextData.actId

					if _.any(slot1:getShipIds(), function (slot0)
						local slot1
						slot1 = getProxy(BayProxy):RawGetShipById(slot0)

						if not slot1 then
							return
						end

						slot2, slot3 = ShipStatus.ShipStatusCheck("inChallenge", slot1)

						if not slot2 then
							pg.TipsMgr.GetInstance():ShowTips(slot3)

							return true
						end
					end) then
						return
					end

					slot2()
				end, slot0)
			end,
			function (slot0)
				slot0_1.viewComponent:emit(slot0_0.BEGIN_STAGE)
			end
		})
	end)
	slot0_1:bind(slot0_0.BEGIN_STAGE, function (slot0)
		slot0_1:sendNotification(GAME.BEGIN_STAGE, {
			stageId = slot0_1.contextData.stageId,
			system = slot0_1.contextData.system,
			actId = slot0_1.contextData.actId
		})
	end)
	slot0_1:bind(slot0_0.ON_CMD_SKILL, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = CommanderSkillMediator,
			viewComponent = CommanderSkillLayer,
			data = {
				skill = slot1
			}
		}))
	end)
	slot0_1:bind(slot0_0.ON_SELECT_COMMANDER, function (slot0, slot1, slot2)
		slot0_0.onSelectCommander(_.map({
			FleetProxy.CHALLENGE_FLEET_ID,
			FleetProxy.CHALLENGE_SUB_FLEET_ID
		}, function (slot0)
			return getProxy(FleetProxy):getFleetById(slot0)
		end), slot1, slot2)
	end)
end

slot0_0.onAutoBtn = function(slot0, slot1)
	slot0:sendNotification(GAME.AUTO_BOT, {
		isActiveBot = slot1.isOn,
		toggle = slot1.toggle,
		system = slot0.contextData.system
	})
end

slot0_0.onAutoSubBtn = function(slot0, slot1)
	slot0:sendNotification(GAME.AUTO_SUB, {
		isActiveSub = slot1.isOn,
		toggle = slot1.toggle,
		system = slot0.contextData.system
	})
end

slot0_0.changeFleet = function(slot0, slot1_1)
	slot0.contextData.fleetIndex = table.indexof(slot0.contextData.fleets, _.detect(slot0.contextData.fleets, function (slot0)
		return slot0.id == slot1_1
	end))

	slot0.viewComponent:SetCurrentFleet(slot1_1)
	slot0.viewComponent:UpdateFleetView(true)
	slot0.viewComponent:SetFleetStepper()
end

slot0_0.refreshEdit = function(slot0, slot1)
	slot0.viewComponent:UpdateFleetView(false)

	slot2 = slot0.contextData.fleets

	slot0.viewComponent:SetSubFlag(slot2[#slot2]:isLegalToFight() == true)
	getProxy(FleetProxy):updateFleet(slot1)
end

slot0_0.removeShipFromFleet = function(slot0, slot1, slot2)
	if not slot1:canRemove(slot2) then
		slot3, slot4 = slot1:getShipPos(slot2)

		pg.TipsMgr.GetInstance():ShowTips(i18n("ship_formationUI_removeError_onlyShip", slot2:getConfigTable().name, slot1.name, Fleet.C_TEAM_NAME[slot4]))

		return false
	end

	slot1:removeShip(slot2)

	return true
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.BEGIN_STAGE_DONE,
		GAME.BEGIN_STAGE_ERRO
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot3, slot4
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.BEGIN_STAGE_DONE then
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.COMBATLOAD, slot3)
	elseif slot2 == GAME.BEGIN_STAGE_ERRO and slot3 == 3 then
		slot4 = pg.MsgboxMgr.GetInstance()

		slot4:ShowMsgBox({
			hideNo = true,
			content = i18n("battle_preCombatMediator_timeout"),
			onYes = function ()
				slot0_1.viewComponent:emit(BaseUI.ON_CLOSE)
			end
		})
	end
end

slot0_0.remove = function(slot0)
	slot0_0.super.remove(slot0)
end

slot0_0.getDockCallbackFuncs = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4)
	local slot5_1
	slot5_1 = getProxy(BayProxy)

	return function (slot0, slot1)
		local slot2, slot3
		slot2, slot3 = ShipStatus.ShipStatusCheck("inChallenge", slot0, slot1)

		if not slot2 then
			return slot2, slot3
		end

		if slot0_1 and slot0_1:isSameKind(slot0) then
			return true
		end

		for slot7, slot8 in ipairs(slot3_1) do
			if slot0:isSameKind(slot5_1:getShipById(slot8)) then
				return false, i18n("ship_formationMediator_changeNameError_sameShip")
			end
		end

		return true
	end, function (slot0, slot1, slot2)
		slot1()
	end, function (slot0)
		local slot1, slot2
		if #slot0 == 0 then
			if slot0_1 then
				slot1_1:removeShip(slot0_1)
			end
		elseif #slot0 > 0 then
			slot2 = slot5_1:getShipById(slot0[1])

			if slot1_1:getShipPos(slot0_1) then
				slot1_1:removeShip(slot0_1)

				if slot2.id == slot0_1.id then
					slot1 = nil
				end
			end

			slot1_1:insertShip(slot2, slot1, slot2_1)
			slot1_1:RemoveUnusedItems()
		end

		getProxy(FleetProxy):updateFleet(slot1_1)
	end
end

slot0_0.onSelectCommander = function(slot0_1, slot1_1, slot2_1)
	local slot4, slot3_1
	slot3_1 = _.detect(slot0_1, function (slot0)
		return slot0.id == slot2_1
	end)

	assert(slot3_1)

	slot4 = slot3_1:getCommanderByPos(slot1_1)

	pg.m02:sendNotification(GAME.GO_SCENE, SCENE.COMMANDERCAT, {
		maxCount = 1,
		mode = CommanderCatScene.MODE_SELECT,
		fleetType = CommanderCatScene.FLEET_TYPE_LIMIT_CHALLENGE,
		activeCommander = slot4,
		ignoredIds = {},
		onCommander = function (slot0)
			return true
		end,
		onSelected = function (slot0, slot1)
			local slot2, slot3
			slot2 = slot0[1]
			slot3 = getProxy(CommanderProxy):getCommanderById(slot2)

			for slot7, slot8 in pairs(slot0_1) do
				if slot8.id == slot2_1 then
					for slot13, slot14 in pairs(slot8:getCommanders()) do
						if slot14.groupId == slot3.groupId and slot13 ~= slot1_1 then
							pg.TipsMgr.GetInstance():ShowTips(i18n("commander_can_not_select_same_group"))

							return
						end
					end
				else
					for slot13, slot14 in pairs(slot8:getCommanders()) do
						if slot2 == slot14.id then
							pg.TipsMgr.GetInstance():ShowTips(i18n("commander_is_in_fleet_already"))

							return
						end
					end
				end
			end

			slot3_1:updateCommanderByPos(slot1_1, slot3)
			getProxy(FleetProxy):updateFleet(slot3_1)
			slot1()
		end,
		onQuit = function (slot0)
			slot3_1:updateCommanderByPos(slot1_1, nil)
			getProxy(FleetProxy):updateFleet(slot3_1)
			slot0()
		end
	})
end

return slot0_0
